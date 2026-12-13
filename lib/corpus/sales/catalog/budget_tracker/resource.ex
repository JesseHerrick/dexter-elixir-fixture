defmodule Corpus.Sales.Catalog.BudgetTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Catalog.BudgetTracker.Resource
  end
end

defmodule Corpus.Sales.Catalog.BudgetTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Catalog.BudgetTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
