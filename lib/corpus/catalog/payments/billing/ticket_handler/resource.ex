defmodule Corpus.Catalog.Payments.Billing.TicketHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Payments.Billing.TicketHandler.Resource
  end
end

defmodule Corpus.Catalog.Payments.Billing.TicketHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Payments.Billing.TicketHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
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
