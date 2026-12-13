defmodule Corpus.Shipping.Finance.Regional.StockRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Finance.Regional.StockRegistry.Resource
  end
end

defmodule Corpus.Shipping.Finance.Regional.StockRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Finance.Regional.StockRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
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
