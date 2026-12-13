defmodule Corpus.Reports.Catalog.CreditPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Catalog.CreditPlanner.Resource
  end
end

defmodule Corpus.Reports.Catalog.CreditPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Catalog.CreditPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :credit_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:credit_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_credit_key, action: :read, get_by: [:credit_key]
    define :create_record, action: :create, args: [:credit_key]
  end
end
