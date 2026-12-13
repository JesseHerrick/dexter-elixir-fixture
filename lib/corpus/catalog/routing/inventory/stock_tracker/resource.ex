defmodule Corpus.Catalog.Routing.Inventory.StockTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Inventory.StockTracker.Resource
  end
end

defmodule Corpus.Catalog.Routing.Inventory.StockTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Inventory.StockTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
