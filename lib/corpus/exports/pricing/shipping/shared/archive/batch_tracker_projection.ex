defprotocol Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Export,
  for: Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Shipping.Shared.Archive.BatchTracker.Export.export(record, options)}
    end
  end
end
