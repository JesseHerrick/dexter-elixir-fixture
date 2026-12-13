defmodule Corpus.Orders.Returns.RecordTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Returns.RecordTracker.Resource
  end
end

defmodule Corpus.Orders.Returns.RecordTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Returns.RecordTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
