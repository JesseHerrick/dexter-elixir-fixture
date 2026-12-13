defmodule Corpus.Finance.Reports.Regional.Shared.QuoteFilter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Reports.Regional.Shared.QuoteFilter.Resource
  end
end

defmodule Corpus.Finance.Reports.Regional.Shared.QuoteFilter.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Reports.Regional.Shared.QuoteFilter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :address_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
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
