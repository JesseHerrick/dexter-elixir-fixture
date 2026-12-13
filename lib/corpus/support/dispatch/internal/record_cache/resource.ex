defmodule Corpus.Support.Dispatch.Internal.RecordCache.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Support.Dispatch.Internal.RecordCache.Resource
  end
end

defmodule Corpus.Support.Dispatch.Internal.RecordCache.Resource do
  use Ash.Resource,
    domain: Corpus.Support.Dispatch.Internal.RecordCache.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :record_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :cart_hint, :integer, public?: true
    attribute :item_hint, :boolean, public?: true
    attribute :claim_hint, :string, public?: true
    attribute :entry_hint, :boolean, public?: true
    attribute :address_hint, :string, public?: true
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
