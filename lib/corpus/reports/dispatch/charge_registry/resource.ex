defmodule Corpus.Reports.Dispatch.ChargeRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Dispatch.ChargeRegistry.Resource
  end
end

defmodule Corpus.Reports.Dispatch.ChargeRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Dispatch.ChargeRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
