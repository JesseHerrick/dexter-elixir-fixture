defmodule Corpus.Events.Pricing.Analytics.StockResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Events.Pricing.Analytics.StockResolver.Resource
  end
end

defmodule Corpus.Events.Pricing.Analytics.StockResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Events.Pricing.Analytics.StockResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:stock_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
