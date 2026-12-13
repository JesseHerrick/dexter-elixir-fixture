defmodule Corpus.Catalog.Orders.Finance.TicketEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Finance.TicketEncoder.Resource
  end
end

defmodule Corpus.Catalog.Orders.Finance.TicketEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Finance.TicketEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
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
