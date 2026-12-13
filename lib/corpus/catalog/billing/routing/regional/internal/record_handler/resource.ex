defmodule Corpus.Catalog.Billing.Routing.Regional.Internal.RecordHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Billing.Routing.Regional.Internal.RecordHandler.Resource
  end
end

defmodule Corpus.Catalog.Billing.Routing.Regional.Internal.RecordHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Billing.Routing.Regional.Internal.RecordHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :account_hint, :string, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :stock_hint, :boolean, public?: true
    attribute :route_hint, :string, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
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
