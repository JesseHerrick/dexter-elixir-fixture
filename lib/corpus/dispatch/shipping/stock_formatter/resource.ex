defmodule Corpus.Dispatch.Shipping.StockFormatter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Dispatch.Shipping.StockFormatter.Resource
  end
end

defmodule Corpus.Dispatch.Shipping.StockFormatter.Resource do
  use Ash.Resource,
    domain: Corpus.Dispatch.Shipping.StockFormatter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :stock_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:stock_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_stock_key, action: :read, get_by: [:stock_key]
    define :create_record, action: :create, args: [:stock_key]
  end
end
