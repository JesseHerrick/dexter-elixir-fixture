defmodule Corpus.Sales.Events.QuoteRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Events.QuoteRegistry.Resource
  end
end

defmodule Corpus.Sales.Events.QuoteRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Events.QuoteRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:quote_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
