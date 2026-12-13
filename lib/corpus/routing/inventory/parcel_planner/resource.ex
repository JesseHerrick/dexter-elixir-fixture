defmodule Corpus.Routing.Inventory.ParcelPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Inventory.ParcelPlanner.Resource
  end
end

defmodule Corpus.Routing.Inventory.ParcelPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Inventory.ParcelPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
