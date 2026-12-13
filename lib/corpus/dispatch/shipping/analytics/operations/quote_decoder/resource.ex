defmodule Corpus.Dispatch.Shipping.Analytics.Operations.QuoteDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Shipping.Analytics.Operations.QuoteDecoder.Resource
  end
end

defmodule Corpus.Dispatch.Shipping.Analytics.Operations.QuoteDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Shipping.Analytics.Operations.QuoteDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:quote_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_quote_key, action: :read, get_by: [:quote_key]
    define :create_record, action: :create, args: [:quote_key]
  end
end
