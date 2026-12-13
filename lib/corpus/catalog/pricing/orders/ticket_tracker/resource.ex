defmodule Corpus.Catalog.Pricing.Orders.TicketTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Orders.TicketTracker.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Orders.TicketTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Orders.TicketTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
