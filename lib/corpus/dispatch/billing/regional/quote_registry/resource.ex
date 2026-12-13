defmodule Corpus.Dispatch.Billing.Regional.QuoteRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Billing.Regional.QuoteRegistry.Resource
  end
end

defmodule Corpus.Dispatch.Billing.Regional.QuoteRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Billing.Regional.QuoteRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :quote_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :item_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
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
