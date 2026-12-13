defmodule Corpus.Finance.Support.Archive.TicketFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Support.Archive.TicketFilter.Resource
  end
end

defmodule Corpus.Finance.Support.Archive.TicketFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Support.Archive.TicketFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :ticket_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
