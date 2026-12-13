defmodule Corpus.Events.Orders.BatchPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Orders.BatchPlanner.Resource
  end
end

defmodule Corpus.Events.Orders.BatchPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Orders.BatchPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :order_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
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
