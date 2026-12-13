defmodule Corpus.Returns.Catalog.ChargePlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Returns.Catalog.ChargePlanner.Resource
  end
end

defmodule Corpus.Returns.Catalog.ChargePlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Returns.Catalog.ChargePlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :address_hint, :string, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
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
