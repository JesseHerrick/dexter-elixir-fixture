defmodule Corpus.Ledger.Events.TicketBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Events.TicketBuilder.Resource
  end
end

defmodule Corpus.Ledger.Events.TicketBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Events.TicketBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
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
