defmodule Corpus.Catalog.Shipping.Orders.ItemPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Orders.ItemPlanner.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Orders.ItemPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Orders.ItemPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
