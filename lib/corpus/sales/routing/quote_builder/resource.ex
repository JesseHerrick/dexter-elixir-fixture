defmodule Corpus.Sales.Routing.QuoteBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Routing.QuoteBuilder.Resource
  end
end

defmodule Corpus.Sales.Routing.QuoteBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Routing.QuoteBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :budget_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
