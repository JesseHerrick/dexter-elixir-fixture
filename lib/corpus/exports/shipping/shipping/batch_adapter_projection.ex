defprotocol Corpus.Shipping.Shipping.BatchAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Shipping.BatchAdapter.Export,
  for: Corpus.Shipping.Shipping.BatchAdapter.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Shipping.BatchAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Shipping.BatchAdapter.Export.export(record, options)}
    end
  end
end
