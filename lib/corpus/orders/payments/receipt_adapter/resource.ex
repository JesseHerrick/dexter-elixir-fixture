defmodule Corpus.Orders.Payments.ReceiptAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Payments.ReceiptAdapter.Resource
  end
end

defmodule Corpus.Orders.Payments.ReceiptAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Payments.ReceiptAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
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
