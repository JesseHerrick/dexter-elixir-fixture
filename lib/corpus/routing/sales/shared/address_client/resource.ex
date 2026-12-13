defmodule Corpus.Routing.Sales.Shared.AddressClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Sales.Shared.AddressClient.Resource
  end
end

defmodule Corpus.Routing.Sales.Shared.AddressClient.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Sales.Shared.AddressClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:address_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
