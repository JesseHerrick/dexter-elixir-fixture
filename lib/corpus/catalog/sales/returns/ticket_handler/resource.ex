defmodule Corpus.Catalog.Sales.Returns.TicketHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Returns.TicketHandler.Resource
  end
end

defmodule Corpus.Catalog.Sales.Returns.TicketHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Returns.TicketHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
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
