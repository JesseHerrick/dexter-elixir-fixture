defprotocol Corpus.Routing.Shipping.Analytics.BatchDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Shipping.Analytics.BatchDecoder.Export,
  for: Corpus.Routing.Shipping.Analytics.BatchDecoder.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Shipping.Analytics.BatchDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Shipping.Analytics.BatchDecoder.Export.export(record, options)}
    end
  end
end
