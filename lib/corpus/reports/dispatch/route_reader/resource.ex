defmodule Corpus.Reports.Dispatch.RouteReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Dispatch.RouteReader.Resource
  end
end

defmodule Corpus.Reports.Dispatch.RouteReader.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Dispatch.RouteReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
