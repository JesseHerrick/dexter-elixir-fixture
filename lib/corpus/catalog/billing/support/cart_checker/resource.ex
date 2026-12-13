defmodule Corpus.Catalog.Billing.Support.CartChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Support.CartChecker.Resource
  end
end

defmodule Corpus.Catalog.Billing.Support.CartChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Support.CartChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
