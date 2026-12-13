defmodule Corpus.Catalog.Returns.Support.Analytics.RecordClient.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Returns.Support.Analytics.RecordClient.Resource
  end
end

defmodule Corpus.Catalog.Returns.Support.Analytics.RecordClient.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Returns.Support.Analytics.RecordClient.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :string, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :account_hint, :string, public?: true
    attribute :record_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:record_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_record_key, action: :read, get_by: [:record_key]
    define :create_record, action: :create, args: [:record_key]
  end
end
