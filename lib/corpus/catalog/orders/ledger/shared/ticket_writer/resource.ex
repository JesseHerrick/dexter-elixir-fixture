defmodule Corpus.Catalog.Orders.Ledger.Shared.TicketWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Ledger.Shared.TicketWriter.Resource
  end
end

defmodule Corpus.Catalog.Orders.Ledger.Shared.TicketWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Ledger.Shared.TicketWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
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
