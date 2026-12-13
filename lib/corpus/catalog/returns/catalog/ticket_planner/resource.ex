defmodule Corpus.Catalog.Returns.Catalog.TicketPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Catalog.TicketPlanner.Resource
  end
end

defmodule Corpus.Catalog.Returns.Catalog.TicketPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Catalog.TicketPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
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
