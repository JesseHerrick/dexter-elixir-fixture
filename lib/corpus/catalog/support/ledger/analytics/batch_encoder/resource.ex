defmodule Corpus.Catalog.Support.Ledger.Analytics.BatchEncoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Ledger.Analytics.BatchEncoder.Resource
  end
end

defmodule Corpus.Catalog.Support.Ledger.Analytics.BatchEncoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Ledger.Analytics.BatchEncoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:batch_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
