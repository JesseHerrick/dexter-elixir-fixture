defprotocol Corpus.Support.Sales.Internal.Shared.OrderWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Sales.Internal.Shared.OrderWriter.Export,
  for: Corpus.Support.Sales.Internal.Shared.OrderWriter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Sales.Internal.Shared.OrderWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Sales.Internal.Shared.OrderWriter.Export.export(record, options)}
    end
  end
end
