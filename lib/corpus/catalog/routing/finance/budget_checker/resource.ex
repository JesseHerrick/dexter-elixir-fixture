defmodule Corpus.Catalog.Routing.Finance.BudgetChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.Finance.BudgetChecker.Resource
  end
end

defmodule Corpus.Catalog.Routing.Finance.BudgetChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.Finance.BudgetChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
