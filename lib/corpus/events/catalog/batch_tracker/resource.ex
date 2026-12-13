defmodule Corpus.Events.Catalog.BatchTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Catalog.BatchTracker.Resource
  end
end

defmodule Corpus.Events.Catalog.BatchTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Catalog.BatchTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
