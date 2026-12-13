defmodule Corpus.Catalog.Routing.ChargeValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Routing.ChargeValidator.Resource
  end
end

defmodule Corpus.Catalog.Routing.ChargeValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Routing.ChargeValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :quote_hint, :string, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:charge_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
