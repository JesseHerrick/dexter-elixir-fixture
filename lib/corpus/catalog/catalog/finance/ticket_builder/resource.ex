defmodule Corpus.Catalog.Catalog.Finance.TicketBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Finance.TicketBuilder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Finance.TicketBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Finance.TicketBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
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
