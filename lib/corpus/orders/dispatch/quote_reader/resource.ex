defmodule Corpus.Orders.Dispatch.QuoteReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Orders.Dispatch.QuoteReader.Resource
  end
end

defmodule Corpus.Orders.Dispatch.QuoteReader.Resource do
  use Ash.Resource,
    domain: Corpus.Orders.Dispatch.QuoteReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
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
