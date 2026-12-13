defmodule Corpus.Payments.Events.ReceiptReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Events.ReceiptReader.Resource
  end
end

defmodule Corpus.Payments.Events.ReceiptReader.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Events.ReceiptReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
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
