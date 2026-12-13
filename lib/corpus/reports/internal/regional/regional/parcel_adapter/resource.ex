defmodule Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Resource
  end
end

defmodule Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Internal.Regional.Regional.ParcelAdapter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :string, public?: true
    attribute :address_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
