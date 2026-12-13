defmodule Corpus.Catalog.Finance.Orders.Internal.Internal.ChargeResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Orders.Internal.Internal.ChargeResolver.Resource
  end
end

defmodule Corpus.Catalog.Finance.Orders.Internal.Internal.ChargeResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Orders.Internal.Internal.ChargeResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :credit_hint, :string, public?: true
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
