defmodule Corpus.Ledger.Payments.RouteClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Payments.RouteClient.Resource
  end
end

defmodule Corpus.Ledger.Payments.RouteClient.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Payments.RouteClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :route_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
    attribute :order_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
