defprotocol Corpus.Shipping.Billing.Shared.CreditHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Billing.Shared.CreditHandler.Export,
  for: Corpus.Shipping.Billing.Shared.CreditHandler.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Billing.Shared.CreditHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Billing.Shared.CreditHandler.Export.export(record, options)}
    end
  end
end
