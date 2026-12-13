defmodule Corpus.Catalog.Returns.Billing.ReceiptValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Billing.ReceiptValidator.Resource
  end
end

defmodule Corpus.Catalog.Returns.Billing.ReceiptValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Billing.ReceiptValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
