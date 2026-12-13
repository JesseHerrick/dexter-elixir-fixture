defmodule Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Resource
  end
end

defmodule Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :budget_hint, :boolean, public?: true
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
