defmodule Corpus.Catalog.Sales.Payments.Shared.Regional.TicketRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Payments.Shared.Regional.TicketRegistry.Resource
  end
end

defmodule Corpus.Catalog.Sales.Payments.Shared.Regional.TicketRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Payments.Shared.Regional.TicketRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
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
