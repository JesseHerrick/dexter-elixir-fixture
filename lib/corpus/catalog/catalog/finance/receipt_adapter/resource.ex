defmodule Corpus.Catalog.Catalog.Finance.ReceiptAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Finance.ReceiptAdapter.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Finance.ReceiptAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Finance.ReceiptAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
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
