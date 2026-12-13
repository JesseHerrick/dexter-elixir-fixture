defprotocol Corpus.Sales.Payments.Archive.OrderAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Payments.Archive.OrderAdapter.Export,
  for: Corpus.Sales.Payments.Archive.OrderAdapter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Payments.Archive.OrderAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Payments.Archive.OrderAdapter.Export.export(record, options)}
    end
  end
end
