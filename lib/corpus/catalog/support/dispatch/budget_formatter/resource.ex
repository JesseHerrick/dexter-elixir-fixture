defmodule Corpus.Catalog.Support.Dispatch.BudgetFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Dispatch.BudgetFormatter.Resource
  end
end

defmodule Corpus.Catalog.Support.Dispatch.BudgetFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Dispatch.BudgetFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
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
