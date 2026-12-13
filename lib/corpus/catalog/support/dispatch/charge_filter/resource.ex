defmodule Corpus.Catalog.Support.Dispatch.ChargeFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Dispatch.ChargeFilter.Resource
  end
end

defmodule Corpus.Catalog.Support.Dispatch.ChargeFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Dispatch.ChargeFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :parcel_hint, :boolean, public?: true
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
