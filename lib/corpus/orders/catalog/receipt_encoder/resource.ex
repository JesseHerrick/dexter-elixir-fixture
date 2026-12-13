defmodule Corpus.Orders.Catalog.ReceiptEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Catalog.ReceiptEncoder.Resource
  end
end

defmodule Corpus.Orders.Catalog.ReceiptEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Catalog.ReceiptEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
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
