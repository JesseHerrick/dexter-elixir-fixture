defmodule Corpus.Routing.Reports.QuoteFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Routing.Reports.QuoteFormatter.Resource
  end
end

defmodule Corpus.Routing.Reports.QuoteFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Routing.Reports.QuoteFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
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
