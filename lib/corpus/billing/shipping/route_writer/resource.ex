defmodule Corpus.Billing.Shipping.RouteWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Billing.Shipping.RouteWriter.Resource
  end
end

defmodule Corpus.Billing.Shipping.RouteWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Billing.Shipping.RouteWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:route_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_route_key, action: :read, get_by: [:route_key]
    define :create_record, action: :create, args: [:route_key]
  end
end
