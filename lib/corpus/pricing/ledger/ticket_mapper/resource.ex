defmodule Corpus.Pricing.Ledger.TicketMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Ledger.TicketMapper.Resource
  end
end

defmodule Corpus.Pricing.Ledger.TicketMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Ledger.TicketMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
