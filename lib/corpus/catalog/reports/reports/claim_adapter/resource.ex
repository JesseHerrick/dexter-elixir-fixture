defmodule Corpus.Catalog.Reports.Reports.ClaimAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Reports.ClaimAdapter.Resource
  end
end

defmodule Corpus.Catalog.Reports.Reports.ClaimAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Reports.ClaimAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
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
