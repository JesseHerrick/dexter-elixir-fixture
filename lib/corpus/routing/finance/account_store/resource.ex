defmodule Corpus.Routing.Finance.AccountStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Finance.AccountStore.Resource
  end
end

defmodule Corpus.Routing.Finance.AccountStore.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Finance.AccountStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :account_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:account_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_account_key, action: :read, get_by: [:account_key]
    define :create_record, action: :create, args: [:account_key]
  end
end
