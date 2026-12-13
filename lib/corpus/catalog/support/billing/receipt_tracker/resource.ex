defmodule Corpus.Catalog.Support.Billing.ReceiptTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Billing.ReceiptTracker.Resource
  end
end

defmodule Corpus.Catalog.Support.Billing.ReceiptTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Billing.ReceiptTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:receipt_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_receipt_key, action: :read, get_by: [:receipt_key]
    define :create_record, action: :create, args: [:receipt_key]
  end
end
