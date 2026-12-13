defmodule Corpus.Catalog.Payments.Ledger.TicketAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Ledger.TicketAdapter.Resource
  end
end

defmodule Corpus.Catalog.Payments.Ledger.TicketAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Ledger.TicketAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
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
