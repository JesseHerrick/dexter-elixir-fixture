defmodule Corpus.Reports.Sales.BatchPlanner.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Reports.Sales.BatchPlanner.Resource
  end
end

defmodule Corpus.Reports.Sales.BatchPlanner.Resource do
  use Ash.Resource,
    domain: Corpus.Reports.Sales.BatchPlanner.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :order_hint, :integer, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :receipt_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:queued, :ready]], default: :queued
  end

  actions do
    defaults [:read, create: [:batch_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
