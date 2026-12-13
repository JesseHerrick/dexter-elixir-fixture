defmodule Corpus.Catalog.Pricing.Shipping.Operations.TicketFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Shipping.Operations.TicketFormatter.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Shipping.Operations.TicketFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Shipping.Operations.TicketFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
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
