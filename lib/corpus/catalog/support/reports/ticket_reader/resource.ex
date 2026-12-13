defmodule Corpus.Catalog.Support.Reports.TicketReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Reports.TicketReader.Resource
  end
end

defmodule Corpus.Catalog.Support.Reports.TicketReader.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Reports.TicketReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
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
