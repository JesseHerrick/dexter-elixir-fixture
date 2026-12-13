defmodule Corpus.Catalog.Catalog.Returns.Archive.BudgetDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Catalog.Returns.Archive.BudgetDecoder.Resource
  end
end

defmodule Corpus.Catalog.Catalog.Returns.Archive.BudgetDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Catalog.Returns.Archive.BudgetDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
