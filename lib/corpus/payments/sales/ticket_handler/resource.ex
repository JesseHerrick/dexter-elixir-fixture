defmodule Corpus.Payments.Sales.TicketHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Sales.TicketHandler.Resource
  end
end

defmodule Corpus.Payments.Sales.TicketHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Sales.TicketHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
