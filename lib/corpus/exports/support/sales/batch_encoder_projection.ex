defprotocol Corpus.Support.Sales.BatchEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Sales.BatchEncoder.Export, for: Corpus.Support.Sales.BatchEncoder.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Sales.BatchEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Sales.BatchEncoder.Export.export(record, options)}
    end
  end
end
