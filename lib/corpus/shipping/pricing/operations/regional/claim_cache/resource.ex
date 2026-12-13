defmodule Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Resource
  end
end

defmodule Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Pricing.Operations.Regional.ClaimCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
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
