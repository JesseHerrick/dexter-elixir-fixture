defmodule Corpus.Shipping.Routing.Shared.BudgetCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Routing.Shared.BudgetCache.Resource
  end
end

defmodule Corpus.Shipping.Routing.Shared.BudgetCache.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Routing.Shared.BudgetCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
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
