defmodule Corpus.Sales.Inventory.ReceiptAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Inventory.ReceiptAdapter.Resource
  end
end

defmodule Corpus.Sales.Inventory.ReceiptAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Inventory.ReceiptAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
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
