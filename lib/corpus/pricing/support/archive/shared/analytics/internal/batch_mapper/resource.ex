defmodule Corpus.Pricing.Support.Archive.Shared.Analytics.Internal.BatchMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Pricing.Support.Archive.Shared.Analytics.Internal.BatchMapper.Resource
  end
end

defmodule Corpus.Pricing.Support.Archive.Shared.Analytics.Internal.BatchMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Pricing.Support.Archive.Shared.Analytics.Internal.BatchMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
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
