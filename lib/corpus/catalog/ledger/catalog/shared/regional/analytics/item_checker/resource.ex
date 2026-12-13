defmodule Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Resource
  end
end

defmodule Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :shipment_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:item_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
