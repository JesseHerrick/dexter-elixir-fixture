defmodule Corpus.Payments.Billing.TicketCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Billing.TicketCache.Resource
  end
end

defmodule Corpus.Payments.Billing.TicketCache.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Billing.TicketCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :route_hint, :string, public?: true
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
