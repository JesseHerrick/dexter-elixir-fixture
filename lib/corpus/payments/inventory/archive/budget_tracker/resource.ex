defmodule Corpus.Payments.Inventory.Archive.BudgetTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Inventory.Archive.BudgetTracker.Resource
  end
end

defmodule Corpus.Payments.Inventory.Archive.BudgetTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Inventory.Archive.BudgetTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:budget_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_budget_key, action: :read, get_by: [:budget_key]
    define :create_record, action: :create, args: [:budget_key]
  end
end
