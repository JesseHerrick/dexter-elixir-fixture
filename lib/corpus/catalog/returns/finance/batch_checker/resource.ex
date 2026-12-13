defmodule Corpus.Catalog.Returns.Finance.BatchChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Finance.BatchChecker.Resource
  end
end

defmodule Corpus.Catalog.Returns.Finance.BatchChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Finance.BatchChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :account_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :parcel_hint, :integer, public?: true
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
