defmodule Corpus.Orders.Events.Operations.Archive.RecordStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Events.Operations.Archive.RecordStore.Resource
  end
end

defmodule Corpus.Orders.Events.Operations.Archive.RecordStore.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Events.Operations.Archive.RecordStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
