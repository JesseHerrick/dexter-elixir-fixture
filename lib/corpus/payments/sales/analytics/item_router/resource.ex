defmodule Corpus.Payments.Sales.Analytics.ItemRouter.Domain do
  use Ash.Domain, validate_config_inclusion?: false

  resources do
    resource Corpus.Payments.Sales.Analytics.ItemRouter.Resource
  end
end

defmodule Corpus.Payments.Sales.Analytics.ItemRouter.Resource do
  use Ash.Resource,
    domain: Corpus.Payments.Sales.Analytics.ItemRouter.Domain,
    data_layer: Ash.DataLayer.Ets

  attributes do
    uuid_primary_key :id
    attribute :item_key, :string, allow_nil?: false, public?: true
    attribute :stock_hint, :integer, public?: true
    attribute :invoice_hint, :boolean, public?: true
    attribute :receipt_hint, :integer, public?: true
    attribute :ticket_hint, :boolean, public?: true
    attribute :claim_hint, :boolean, public?: true
    attribute :batch_hint, :string, public?: true
    attribute :status, :atom, constraints: [one_of: [:draft, :ready]], default: :draft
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
