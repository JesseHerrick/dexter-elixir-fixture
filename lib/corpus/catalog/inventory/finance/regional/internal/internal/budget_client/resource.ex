defmodule Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :budget_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :claim_hint, :boolean, public?: true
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
