defmodule Corpus.Routing.Support.StockMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Support.StockMapper.Resource
  end
end

defmodule Corpus.Routing.Support.StockMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Support.StockMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:stock_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
