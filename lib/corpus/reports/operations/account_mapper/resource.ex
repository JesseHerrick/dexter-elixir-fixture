defmodule Corpus.Reports.Operations.AccountMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Operations.AccountMapper.Resource
  end
end

defmodule Corpus.Reports.Operations.AccountMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Operations.AccountMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:account_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
