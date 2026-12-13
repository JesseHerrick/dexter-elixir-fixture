defmodule Corpus.Catalog.Billing.Routing.ChargeHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Routing.ChargeHandler.Resource
  end
end

defmodule Corpus.Catalog.Billing.Routing.ChargeHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Routing.ChargeHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:charge_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
