defmodule Corpus.Catalog.Sales.Billing.Internal.RecordTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Billing.Internal.RecordTracker.Resource
  end
end

defmodule Corpus.Catalog.Sales.Billing.Internal.RecordTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Billing.Internal.RecordTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
