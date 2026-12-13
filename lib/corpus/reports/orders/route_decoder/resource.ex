defmodule Corpus.Reports.Orders.RouteDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Orders.RouteDecoder.Resource
  end
end

defmodule Corpus.Reports.Orders.RouteDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Orders.RouteDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:route_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_route_key, action: :read, get_by: [:route_key]
    define :create_record, action: :create, args: [:route_key]
  end
end
