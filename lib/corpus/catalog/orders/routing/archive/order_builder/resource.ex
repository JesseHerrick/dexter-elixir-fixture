defmodule Corpus.Catalog.Orders.Routing.Archive.OrderBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Routing.Archive.OrderBuilder.Resource
  end
end

defmodule Corpus.Catalog.Orders.Routing.Archive.OrderBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Routing.Archive.OrderBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
