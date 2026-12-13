defmodule Corpus.Catalog.Dispatch.Inventory.Internal.Operations.RecordWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Inventory.Internal.Operations.RecordWriter.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Inventory.Internal.Operations.RecordWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Inventory.Internal.Operations.RecordWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:record_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
