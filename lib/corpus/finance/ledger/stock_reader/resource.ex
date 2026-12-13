defmodule Corpus.Finance.Ledger.StockReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Ledger.StockReader.Resource
  end
end

defmodule Corpus.Finance.Ledger.StockReader.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Ledger.StockReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
