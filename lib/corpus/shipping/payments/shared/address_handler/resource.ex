defmodule Corpus.Shipping.Payments.Shared.AddressHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Shipping.Payments.Shared.AddressHandler.Resource
  end
end

defmodule Corpus.Shipping.Payments.Shared.AddressHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Shipping.Payments.Shared.AddressHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :entry_hint, :string, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :receipt_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
  end

  actions do
    defaults [:read, create: [:address_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_address_key, action: :read, get_by: [:address_key]
    define :create_record, action: :create, args: [:address_key]
  end
end
