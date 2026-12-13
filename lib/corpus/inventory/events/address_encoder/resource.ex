defmodule Corpus.Inventory.Events.AddressEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Inventory.Events.AddressEncoder.Resource
  end
end

defmodule Corpus.Inventory.Events.AddressEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Inventory.Events.AddressEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:address_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
