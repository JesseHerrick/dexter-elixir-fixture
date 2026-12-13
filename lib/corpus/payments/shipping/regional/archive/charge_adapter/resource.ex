defmodule Corpus.Payments.Shipping.Regional.Archive.ChargeAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Shipping.Regional.Archive.ChargeAdapter.Resource
  end
end

defmodule Corpus.Payments.Shipping.Regional.Archive.ChargeAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Shipping.Regional.Archive.ChargeAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :route_hint, :string, public?: true
    attribute :parcel_hint, :string, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
