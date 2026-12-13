defprotocol Corpus.Shipping.Sales.OrderValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Sales.OrderValidator.Export,
  for: Corpus.Shipping.Sales.OrderValidator.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Sales.OrderValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Sales.OrderValidator.Export.export(record, options)}
    end
  end
end
