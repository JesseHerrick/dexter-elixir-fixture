defmodule Corpus.Catalog.Shipping.Routing.Shared.QuoteClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Routing.Shared.QuoteClient.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Routing.Shared.QuoteClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Routing.Shared.QuoteClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
