defmodule Corpus.Ledger.Routing.BatchAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Routing.BatchAdapter.Resource
  end
end

defmodule Corpus.Ledger.Routing.BatchAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Routing.BatchAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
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
