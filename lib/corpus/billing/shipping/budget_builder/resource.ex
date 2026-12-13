defmodule Corpus.Billing.Shipping.BudgetBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Shipping.BudgetBuilder.Resource
  end
end

defmodule Corpus.Billing.Shipping.BudgetBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Shipping.BudgetBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :record_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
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
