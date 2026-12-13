defmodule Corpus.Catalog.Finance.Catalog.ChargeHandler.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Catalog.Finance.Catalog.ChargeHandler.Resource
  end
end

defmodule Corpus.Catalog.Finance.Catalog.ChargeHandler.Resource do
  use Ash.Resource,
    domain: Corpus.Catalog.Finance.Catalog.ChargeHandler.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :charge_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :charge_hint, :integer, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :budget_hint, :integer, public?: true
    attribute :parcel_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:charge_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_charge_key, action: :read, get_by: [:charge_key]
    define :create_record, action: :create, args: [:charge_key]
  end
end
