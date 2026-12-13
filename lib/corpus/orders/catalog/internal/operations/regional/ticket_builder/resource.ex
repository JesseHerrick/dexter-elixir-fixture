defmodule Corpus.Orders.Catalog.Internal.Operations.Regional.TicketBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Catalog.Internal.Operations.Regional.TicketBuilder.Resource
  end
end

defmodule Corpus.Orders.Catalog.Internal.Operations.Regional.TicketBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Catalog.Internal.Operations.Regional.TicketBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
