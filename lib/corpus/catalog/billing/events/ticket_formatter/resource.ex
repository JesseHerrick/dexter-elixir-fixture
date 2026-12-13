defmodule Corpus.Catalog.Billing.Events.TicketFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Events.TicketFormatter.Resource
  end
end

defmodule Corpus.Catalog.Billing.Events.TicketFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Events.TicketFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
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
