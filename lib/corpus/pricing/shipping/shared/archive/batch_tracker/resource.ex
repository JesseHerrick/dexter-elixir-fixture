defmodule Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Resource
  end
end

defmodule Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :account_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:batch_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_batch_key, action: :read, get_by: [:batch_key]
    define :create_record, action: :create, args: [:batch_key]
  end
end
