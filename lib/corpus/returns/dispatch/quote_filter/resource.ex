defmodule Corpus.Returns.Dispatch.QuoteFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Dispatch.QuoteFilter.Resource
  end
end

defmodule Corpus.Returns.Dispatch.QuoteFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Dispatch.QuoteFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :account_hint, :integer, public?: true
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
