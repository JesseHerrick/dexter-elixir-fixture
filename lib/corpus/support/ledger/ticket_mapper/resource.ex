defmodule Corpus.Support.Ledger.TicketMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Ledger.TicketMapper.Resource
  end
end

defmodule Corpus.Support.Ledger.TicketMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Ledger.TicketMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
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
