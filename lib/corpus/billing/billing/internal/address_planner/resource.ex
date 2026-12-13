defmodule Corpus.Billing.Billing.Internal.AddressPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Billing.Internal.AddressPlanner.Resource
  end
end

defmodule Corpus.Billing.Billing.Internal.AddressPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Billing.Internal.AddressPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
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
