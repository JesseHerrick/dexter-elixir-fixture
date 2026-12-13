defmodule Corpus.Catalog.Reports.Routing.Analytics.OrderHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Routing.Analytics.OrderHandler.Resource
  end
end

defmodule Corpus.Catalog.Reports.Routing.Analytics.OrderHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Routing.Analytics.OrderHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :order_key, :string, allow_nil?: false, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
