defmodule Corpus.Ledger.Returns.ParcelMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Ledger.Returns.ParcelMapper.Resource
  end
end

defmodule Corpus.Ledger.Returns.ParcelMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Ledger.Returns.ParcelMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :boolean, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :claim_hint, :integer, public?: true
    attribute :record_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:parcel_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_parcel_key, action: :read, get_by: [:parcel_key]
    define :create_record, action: :create, args: [:parcel_key]
  end
end
