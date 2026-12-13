defmodule Corpus.Shipping.Payments.Regional.BudgetFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Payments.Regional.BudgetFilter.Resource
  end
end

defmodule Corpus.Shipping.Payments.Regional.BudgetFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Payments.Regional.BudgetFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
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
