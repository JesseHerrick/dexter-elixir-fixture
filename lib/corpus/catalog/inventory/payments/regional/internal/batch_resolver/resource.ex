defmodule Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Resource
  end
end

defmodule Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :cart_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
