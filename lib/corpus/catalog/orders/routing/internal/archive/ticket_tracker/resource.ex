defmodule Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Resource
  end
end

defmodule Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:ticket_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_ticket_key, action: :read, get_by: [:ticket_key]
    define :create_record, action: :create, args: [:ticket_key]
  end
end
