defmodule Corpus.Payments.Inventory.BatchDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Inventory.BatchDecoder.Resource
  end
end

defmodule Corpus.Payments.Inventory.BatchDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Inventory.BatchDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :order_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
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
