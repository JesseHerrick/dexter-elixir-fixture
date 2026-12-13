defmodule Corpus.Sales.Routing.Archive.Shared.ClaimCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Routing.Archive.Shared.ClaimCache.Resource
  end
end

defmodule Corpus.Sales.Routing.Archive.Shared.ClaimCache.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Routing.Archive.Shared.ClaimCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
