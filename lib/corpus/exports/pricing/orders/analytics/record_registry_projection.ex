defprotocol Corpus.Pricing.Orders.Analytics.RecordRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Orders.Analytics.RecordRegistry.Export,
  for: Corpus.Pricing.Orders.Analytics.RecordRegistry.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Orders.Analytics.RecordRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Orders.Analytics.RecordRegistry.Export.export(record, options)}
    end
  end
end
