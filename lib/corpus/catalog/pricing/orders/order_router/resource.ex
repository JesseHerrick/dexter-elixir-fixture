defmodule Corpus.Catalog.Pricing.Orders.OrderRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Orders.OrderRouter.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Orders.OrderRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Orders.OrderRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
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
