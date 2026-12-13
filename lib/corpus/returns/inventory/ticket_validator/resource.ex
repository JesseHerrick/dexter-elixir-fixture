defmodule Corpus.Returns.Inventory.TicketValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Inventory.TicketValidator.Resource
  end
end

defmodule Corpus.Returns.Inventory.TicketValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Inventory.TicketValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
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
