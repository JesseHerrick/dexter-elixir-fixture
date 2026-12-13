defmodule Corpus.Returns.Billing.QuoteDecoder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Billing.QuoteDecoder.Resource
  end
end

defmodule Corpus.Returns.Billing.QuoteDecoder.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Billing.QuoteDecoder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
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
