defmodule Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Resource
  end
end

defmodule Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :account_hint, :boolean, public?: true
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
