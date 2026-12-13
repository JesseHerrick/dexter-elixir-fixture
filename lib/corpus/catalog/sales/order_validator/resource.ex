defmodule Corpus.Catalog.Sales.OrderValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Sales.OrderValidator.Resource
  end
end

defmodule Corpus.Catalog.Sales.OrderValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Sales.OrderValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :account_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:order_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_order_key, action: :read, get_by: [:order_key]
    define :create_record, action: :create, args: [:order_key]
  end
end
