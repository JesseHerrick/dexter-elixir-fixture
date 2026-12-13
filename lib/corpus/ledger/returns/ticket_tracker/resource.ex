defmodule Corpus.Ledger.Returns.TicketTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Returns.TicketTracker.Resource
  end
end

defmodule Corpus.Ledger.Returns.TicketTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Returns.TicketTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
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
