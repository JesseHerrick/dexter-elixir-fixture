defmodule Corpus.Catalog.Billing.Reports.Internal.QuoteClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Reports.Internal.QuoteClient.Resource
  end
end

defmodule Corpus.Catalog.Billing.Reports.Internal.QuoteClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Reports.Internal.QuoteClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :order_hint, :integer, public?: true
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
