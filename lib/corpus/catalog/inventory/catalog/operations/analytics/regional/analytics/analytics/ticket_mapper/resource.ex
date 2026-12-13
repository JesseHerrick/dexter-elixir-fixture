defmodule Corpus.Catalog.Inventory.Catalog.Operations.Analytics.Regional.Analytics.Analytics.TicketMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Catalog.Operations.Analytics.Regional.Analytics.Analytics.TicketMapper.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Catalog.Operations.Analytics.Regional.Analytics.Analytics.TicketMapper.Resource do
  use Ash.Resource,
    domain:
      Corpus.Catalog.Inventory.Catalog.Operations.Analytics.Regional.Analytics.Analytics.TicketMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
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
