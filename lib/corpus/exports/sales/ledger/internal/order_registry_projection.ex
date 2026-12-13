defprotocol Corpus.Sales.Ledger.Internal.OrderRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Ledger.Internal.OrderRegistry.Export,
  for: Corpus.Sales.Ledger.Internal.OrderRegistry.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Ledger.Internal.OrderRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Ledger.Internal.OrderRegistry.Export.export(record, options)}
    end
  end
end
