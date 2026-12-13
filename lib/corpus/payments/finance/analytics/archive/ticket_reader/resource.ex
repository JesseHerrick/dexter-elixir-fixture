defmodule Corpus.Payments.Finance.Analytics.Archive.TicketReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Finance.Analytics.Archive.TicketReader.Resource
  end
end

defmodule Corpus.Payments.Finance.Analytics.Archive.TicketReader.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Finance.Analytics.Archive.TicketReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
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
