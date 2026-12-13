defmodule Corpus.Catalog.Catalog.Orders.Operations.ReceiptBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Orders.Operations.ReceiptBuilder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Orders.Operations.ReceiptBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Orders.Operations.ReceiptBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:receipt_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_receipt_key, action: :read, get_by: [:receipt_key]
    define :create_record, action: :create, args: [:receipt_key]
  end
end
