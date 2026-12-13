defmodule Corpus.Catalog.Inventory.Sales.Internal.OrderMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Sales.Internal.OrderMapper.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Sales.Internal.OrderMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Sales.Internal.OrderMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
