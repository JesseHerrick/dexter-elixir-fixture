defmodule Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :quote_hint, :string, public?: true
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
