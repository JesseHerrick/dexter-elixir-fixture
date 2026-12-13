defmodule Corpus.Payments.Dispatch.BudgetStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Dispatch.BudgetStore.Resource
  end
end

defmodule Corpus.Payments.Dispatch.BudgetStore.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Dispatch.BudgetStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:budget_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_budget_key, action: :read, get_by: [:budget_key]
    define :create_record, action: :create, args: [:budget_key]
  end
end
