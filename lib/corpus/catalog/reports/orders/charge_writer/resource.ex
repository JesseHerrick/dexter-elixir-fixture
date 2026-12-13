defmodule Corpus.Catalog.Reports.Orders.ChargeWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Orders.ChargeWriter.Resource
  end
end

defmodule Corpus.Catalog.Reports.Orders.ChargeWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Orders.ChargeWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
