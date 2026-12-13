defmodule Corpus.Inventory.StockRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.StockRouter.Resource
  end
end

defmodule Corpus.Inventory.StockRouter.Resource do
  use Ash.Resource, domain: Corpus.Inventory.StockRouter.Domain, data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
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
