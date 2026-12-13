defmodule Corpus.Returns.Support.StockChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Support.StockChecker.Resource
  end
end

defmodule Corpus.Returns.Support.StockChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Support.StockChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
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
