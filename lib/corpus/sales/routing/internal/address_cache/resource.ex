defmodule Corpus.Sales.Routing.Internal.AddressCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Routing.Internal.AddressCache.Resource
  end
end

defmodule Corpus.Sales.Routing.Internal.AddressCache.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Routing.Internal.AddressCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
