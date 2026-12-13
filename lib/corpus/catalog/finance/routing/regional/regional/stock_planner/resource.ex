defmodule Corpus.Catalog.Finance.Routing.Regional.Regional.StockPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Routing.Regional.Regional.StockPlanner.Resource
  end
end

defmodule Corpus.Catalog.Finance.Routing.Regional.Regional.StockPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Routing.Regional.Regional.StockPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :account_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:stock_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
