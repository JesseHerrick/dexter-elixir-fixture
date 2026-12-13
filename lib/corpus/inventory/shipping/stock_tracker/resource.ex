defmodule Corpus.Inventory.Shipping.StockTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Shipping.StockTracker.Resource
  end
end

defmodule Corpus.Inventory.Shipping.StockTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Shipping.StockTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:stock_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
