defmodule Corpus.Inventory.Events.RecordAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Events.RecordAdapter.Resource
  end
end

defmodule Corpus.Inventory.Events.RecordAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Events.RecordAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
