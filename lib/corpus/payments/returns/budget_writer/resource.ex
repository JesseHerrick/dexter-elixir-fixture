defmodule Corpus.Payments.Returns.BudgetWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Returns.BudgetWriter.Resource
  end
end

defmodule Corpus.Payments.Returns.BudgetWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Returns.BudgetWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :invoice_hint, :string, public?: true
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
