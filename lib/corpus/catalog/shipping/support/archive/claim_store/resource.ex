defmodule Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :claim_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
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
