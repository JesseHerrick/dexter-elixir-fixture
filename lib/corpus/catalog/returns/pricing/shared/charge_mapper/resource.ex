defmodule Corpus.Catalog.Returns.Pricing.Shared.ChargeMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Pricing.Shared.ChargeMapper.Resource
  end
end

defmodule Corpus.Catalog.Returns.Pricing.Shared.ChargeMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Pricing.Shared.ChargeMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
