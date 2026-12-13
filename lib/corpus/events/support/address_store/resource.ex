defmodule Corpus.Events.Support.AddressStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Support.AddressStore.Resource
  end
end

defmodule Corpus.Events.Support.AddressStore.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Support.AddressStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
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
