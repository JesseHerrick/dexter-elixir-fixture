defmodule Corpus.Sales.Dispatch.RouteRegistry.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Sales.Dispatch.RouteRegistry.Resource
  end
end

defmodule Corpus.Sales.Dispatch.RouteRegistry.Resource do
  use Ash.Resource,
    domain: Corpus.Sales.Dispatch.RouteRegistry.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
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
