defmodule Corpus.Catalog.Finance.Sales.Regional.ChargeRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Sales.Regional.ChargeRouter.Resource
  end
end

defmodule Corpus.Catalog.Finance.Sales.Regional.ChargeRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Sales.Regional.ChargeRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:charge_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
