defprotocol Corpus.Ledger.Returns.Shared.Analytics.Regional.BatchCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Returns.Shared.Analytics.Regional.BatchCache.Export,
  for: Corpus.Ledger.Returns.Shared.Analytics.Regional.BatchCache.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Returns.Shared.Analytics.Regional.BatchCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Ledger.Returns.Shared.Analytics.Regional.BatchCache.Export.export(record, options)}
    end
  end
end
