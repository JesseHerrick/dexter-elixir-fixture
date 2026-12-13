defmodule Corpus.Routing.Orders.TicketChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Orders.TicketChecker.Resource
  end
end

defmodule Corpus.Routing.Orders.TicketChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Orders.TicketChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:ticket_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_ticket_key, action: :read, get_by: [:ticket_key]
    define :create_record, action: :create, args: [:ticket_key]
  end
end
