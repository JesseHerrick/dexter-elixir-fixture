defmodule Corpus.Payments.Events.Archive.QuoteAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Events.Archive.QuoteAdapter.Resource
  end
end

defmodule Corpus.Payments.Events.Archive.QuoteAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Events.Archive.QuoteAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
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
