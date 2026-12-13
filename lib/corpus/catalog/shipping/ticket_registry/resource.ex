defmodule Corpus.Catalog.Shipping.TicketRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.TicketRegistry.Resource
  end
end

defmodule Corpus.Catalog.Shipping.TicketRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.TicketRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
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
