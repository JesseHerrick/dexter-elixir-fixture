defmodule Corpus.Finance.Reports.AddressReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Reports.AddressReader.Resource
  end
end

defmodule Corpus.Finance.Reports.AddressReader.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Reports.AddressReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :address_key, :string, allow_nil?: false, public?: true
    attribute :quote_hint, :boolean, public?: true
    attribute :shipment_hint, :boolean, public?: true
    attribute :credit_hint, :integer, public?: true
    attribute :invoice_hint, :string, public?: true
    attribute :charge_hint, :boolean, public?: true
    attribute :batch_hint, :integer, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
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
