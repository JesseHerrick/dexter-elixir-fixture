defmodule Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Resource
  end
end

defmodule Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
