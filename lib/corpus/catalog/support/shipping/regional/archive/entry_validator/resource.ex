defmodule Corpus.Catalog.Support.Shipping.Regional.Archive.EntryValidator.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Support.Shipping.Regional.Archive.EntryValidator.Resource
  end
end

defmodule Corpus.Catalog.Support.Shipping.Regional.Archive.EntryValidator.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Support.Shipping.Regional.Archive.EntryValidator.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :entry_key, :string, allow_nil?: false, public?: true
    attribute :credit_hint, :string, public?: true
    attribute :route_hint, :boolean, public?: true
    attribute :order_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:entry_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_entry_key, action: :read, get_by: [:entry_key]
    define :create_record, action: :create, args: [:entry_key]
  end
end
