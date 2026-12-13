defmodule Corpus.Finance.Sales.ClaimMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false
  resources do
    resource Corpus.Finance.Sales.ClaimMapper.Resource
  end
end

defmodule Corpus.Finance.Sales.ClaimMapper.Resource do
  use Ash.Resource, domain: Corpus.Finance.Sales.ClaimMapper.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:claim_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end

  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
