defprotocol Corpus.Catalog.Routing.Sales.ReceiptPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Sales.ReceiptPlanner.Export,
  for: Corpus.Catalog.Routing.Sales.ReceiptPlanner.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Sales.ReceiptPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Routing.Sales.ReceiptPlanner.Export.export(record, options)}
    end
  end
end
