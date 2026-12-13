defmodule Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Resource
  end
end

defmodule Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Resource do
  use Ash.Resource,
    domain: Corpus.Finance.Shipping.Shared.Analytics.Shared.CartReader.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :cart_key, :string, allow_nil?: false, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :charge_hint, :string, public?: true
    attribute :route_hint, :integer, public?: true
    attribute :credit_hint, :boolean, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :status, :atom, constraints: [one_of: [:pending, :ready]], default: :pending
  end

  actions do
    defaults [:read, create: [:cart_key]]

    update :mark_ready do
      accept []
      change set_attribute(:status, :ready)
    end
  end

  code_interface do
    define :find_cart_key, action: :read, get_by: [:cart_key]
    define :create_record, action: :create, args: [:cart_key]
  end
end
