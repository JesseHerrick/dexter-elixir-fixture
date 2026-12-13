defmodule Corpus.Ledger.Inventory.ParcelAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Inventory.ParcelAdapter.Resource
  end
end

defmodule Corpus.Ledger.Inventory.ParcelAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Inventory.ParcelAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
