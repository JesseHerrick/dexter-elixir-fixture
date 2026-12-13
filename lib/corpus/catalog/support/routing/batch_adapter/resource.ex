defmodule Corpus.Catalog.Support.Routing.BatchAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Routing.BatchAdapter.Resource
  end
end

defmodule Corpus.Catalog.Support.Routing.BatchAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Routing.BatchAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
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
