defprotocol Corpus.Dispatch.Catalog.OrderRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Catalog.OrderRegistry.Export,
  for: Corpus.Dispatch.Catalog.OrderRegistry.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Catalog.OrderRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Catalog.OrderRegistry.Export.export(record, options)}
    end
  end
end
