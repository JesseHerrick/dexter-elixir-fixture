defmodule Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Resource
  end
end

defmodule Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
