defmodule Corpus.Catalog.Finance.Events.AddressFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Events.AddressFormatter.Resource
  end
end

defmodule Corpus.Catalog.Finance.Events.AddressFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Events.AddressFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
