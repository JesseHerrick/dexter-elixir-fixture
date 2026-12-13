defmodule Corpus.Catalog.Payments.Catalog.RouteResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Catalog.RouteResolver.Resource
  end
end

defmodule Corpus.Catalog.Payments.Catalog.RouteResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Catalog.RouteResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:route_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_route_key, action: :read, get_by: [:route_key]
    define :create_record, action: :create, args: [:route_key]
  end
end
