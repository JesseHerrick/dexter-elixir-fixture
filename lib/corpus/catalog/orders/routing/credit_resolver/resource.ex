defmodule Corpus.Catalog.Orders.Routing.CreditResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Orders.Routing.CreditResolver.Resource
  end
end

defmodule Corpus.Catalog.Orders.Routing.CreditResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Orders.Routing.CreditResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:credit_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
