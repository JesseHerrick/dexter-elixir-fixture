defmodule Corpus.Catalog.Finance.Reports.ParcelBuilder.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Reports.ParcelBuilder.Resource
  end
end

defmodule Corpus.Catalog.Finance.Reports.ParcelBuilder.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Reports.ParcelBuilder.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :parcel_key, :string, allow_nil?: false, public?: true
    attribute :shipment_hint, :integer, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :budget_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
