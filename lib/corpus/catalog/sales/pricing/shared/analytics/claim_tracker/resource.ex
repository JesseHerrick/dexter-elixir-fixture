defmodule Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Resource
  end
end

defmodule Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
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
