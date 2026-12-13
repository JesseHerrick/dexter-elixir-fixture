defmodule Corpus.Catalog.Billing.Sales.Operations.BudgetRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Sales.Operations.BudgetRegistry.Resource
  end
end

defmodule Corpus.Catalog.Billing.Sales.Operations.BudgetRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Sales.Operations.BudgetRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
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
