defmodule Corpus.Billing.Payments.QuoteAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Payments.QuoteAdapter.Resource
  end
end

defmodule Corpus.Billing.Payments.QuoteAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Payments.QuoteAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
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
