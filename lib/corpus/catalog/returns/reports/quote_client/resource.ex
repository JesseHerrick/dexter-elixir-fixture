defmodule Corpus.Catalog.Returns.Reports.QuoteClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Reports.QuoteClient.Resource
  end
end

defmodule Corpus.Catalog.Returns.Reports.QuoteClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Reports.QuoteClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
