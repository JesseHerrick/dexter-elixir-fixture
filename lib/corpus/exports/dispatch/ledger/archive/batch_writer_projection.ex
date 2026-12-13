defprotocol Corpus.Dispatch.Ledger.Archive.BatchWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Ledger.Archive.BatchWriter.Export,
  for: Corpus.Dispatch.Ledger.Archive.BatchWriter.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Ledger.Archive.BatchWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Ledger.Archive.BatchWriter.Export.export(record, options)}
    end
  end
end
