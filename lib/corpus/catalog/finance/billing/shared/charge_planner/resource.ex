defmodule Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Resource
  end
end

defmodule Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :record_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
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
