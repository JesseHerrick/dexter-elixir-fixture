defmodule Corpus.Catalog.Pricing.Reports.Internal.BudgetPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Pricing.Reports.Internal.BudgetPlanner.Resource
  end
end

defmodule Corpus.Catalog.Pricing.Reports.Internal.BudgetPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Pricing.Reports.Internal.BudgetPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :batch_hint, :integer, public?: true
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
