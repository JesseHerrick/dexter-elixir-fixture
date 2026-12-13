defmodule Corpus.Inventory.Events.ParcelWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Events.ParcelWriter.Resource
  end
end

defmodule Corpus.Inventory.Events.ParcelWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Events.ParcelWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
