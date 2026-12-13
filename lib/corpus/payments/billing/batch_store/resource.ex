defmodule Corpus.Payments.Billing.BatchStore.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Billing.BatchStore.Resource
  end
end

defmodule Corpus.Payments.Billing.BatchStore.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Billing.BatchStore.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :batch_key, :string, allow_nil?: false, public?: true
    attribute :address_hint, :integer, public?: true
    attribute :cart_hint, :boolean, public?: true
    attribute :ticket_hint, :string, public?: true
    attribute :item_hint, :string, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :invoice_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
