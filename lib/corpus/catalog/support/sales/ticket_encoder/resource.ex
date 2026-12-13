defmodule Corpus.Catalog.Support.Sales.TicketEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Sales.TicketEncoder.Resource
  end
end

defmodule Corpus.Catalog.Support.Sales.TicketEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Sales.TicketEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :quote_hint, :boolean, public?: true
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
