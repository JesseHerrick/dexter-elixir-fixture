defmodule Corpus.Catalog.Payments.Pricing.Analytics.ClaimClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Pricing.Analytics.ClaimClient.Resource
  end
end

defmodule Corpus.Catalog.Payments.Pricing.Analytics.ClaimClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Pricing.Analytics.ClaimClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:claim_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_claim_key, action: :read, get_by: [:claim_key]
    define :create_record, action: :create, args: [:claim_key]
  end
end
