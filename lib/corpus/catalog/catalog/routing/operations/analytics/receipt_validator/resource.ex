defmodule Corpus.Catalog.Catalog.Routing.Operations.Analytics.ReceiptValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Routing.Operations.Analytics.ReceiptValidator.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Routing.Operations.Analytics.ReceiptValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Routing.Operations.Analytics.ReceiptValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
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
