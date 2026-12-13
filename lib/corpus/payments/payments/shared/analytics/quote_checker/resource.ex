defmodule Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Resource
  end
end

defmodule Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :record_hint, :integer, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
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
