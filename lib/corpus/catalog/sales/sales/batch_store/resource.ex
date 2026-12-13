defmodule Corpus.Catalog.Sales.Sales.BatchStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.Sales.BatchStore.Resource
  end
end

defmodule Corpus.Catalog.Sales.Sales.BatchStore.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.Sales.BatchStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
