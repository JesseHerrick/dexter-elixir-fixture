defprotocol Corpus.Sales.Returns.Analytics.Operations.OrderTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Returns.Analytics.Operations.OrderTracker.Export,
  for: Corpus.Sales.Returns.Analytics.Operations.OrderTracker.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Returns.Analytics.Operations.OrderTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Returns.Analytics.Operations.OrderTracker.Export.export(record, options)}
    end
  end
end
