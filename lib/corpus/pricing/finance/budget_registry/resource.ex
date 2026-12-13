defmodule Corpus.Pricing.Finance.BudgetRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Finance.BudgetRegistry.Resource
  end
end

defmodule Corpus.Pricing.Finance.BudgetRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Finance.BudgetRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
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
