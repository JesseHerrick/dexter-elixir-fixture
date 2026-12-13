defmodule Corpus.Returns.Dispatch.BudgetReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Dispatch.BudgetReader.Resource
  end
end

defmodule Corpus.Returns.Dispatch.BudgetReader.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Dispatch.BudgetReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
