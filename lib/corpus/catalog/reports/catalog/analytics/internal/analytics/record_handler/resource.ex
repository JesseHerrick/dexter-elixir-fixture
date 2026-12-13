defmodule Corpus.Catalog.Reports.Catalog.Analytics.Internal.Analytics.RecordHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Reports.Catalog.Analytics.Internal.Analytics.RecordHandler.Resource
  end
end

defmodule Corpus.Catalog.Reports.Catalog.Analytics.Internal.Analytics.RecordHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Reports.Catalog.Analytics.Internal.Analytics.RecordHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :record_hint, :string, public?: true
    attribute :quote_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:record_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
