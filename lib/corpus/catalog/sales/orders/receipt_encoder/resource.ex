defmodule Corpus.Catalog.Sales.Orders.ReceiptEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Orders.ReceiptEncoder.Resource
  end
end

defmodule Corpus.Catalog.Sales.Orders.ReceiptEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Orders.ReceiptEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :receipt_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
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
