defmodule Corpus.Payments.Billing.ItemWriter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Billing.ItemWriter.Resource
  end
end

defmodule Corpus.Payments.Billing.ItemWriter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Billing.ItemWriter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :ticket_hint, :integer, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :entry_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :item_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:item_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_item_key, action: :read, get_by: [:item_key]
    define :create_record, action: :create, args: [:item_key]
  end
end
