defmodule Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Resource
  end
end

defmodule Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:order_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
