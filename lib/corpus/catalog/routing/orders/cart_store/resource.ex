defmodule Corpus.Catalog.Routing.Orders.CartStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Orders.CartStore.Resource
  end
end

defmodule Corpus.Catalog.Routing.Orders.CartStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Orders.CartStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
