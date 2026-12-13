defprotocol Corpus.Catalog.Payments.Billing.OrderBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Billing.OrderBuilder.Export,
  for: Corpus.Catalog.Payments.Billing.OrderBuilder.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Billing.OrderBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Billing.OrderBuilder.Export.export(record, options)}
    end
  end
end
