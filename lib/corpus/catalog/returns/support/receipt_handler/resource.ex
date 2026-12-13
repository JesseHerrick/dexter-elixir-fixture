defmodule Corpus.Catalog.Returns.Support.ReceiptHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Support.ReceiptHandler.Resource
  end
end

defmodule Corpus.Catalog.Returns.Support.ReceiptHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Support.ReceiptHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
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
