defmodule Corpus.Catalog.Shipping.Shipping.EntryMapper.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Shipping.Shipping.EntryMapper.Resource
  end
end

defmodule Corpus.Catalog.Shipping.Shipping.EntryMapper.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Shipping.Shipping.EntryMapper.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :batch_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:entry_key]]

    read :ready do
      filter expr(status == :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
