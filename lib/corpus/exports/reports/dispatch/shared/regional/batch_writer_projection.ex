defprotocol Corpus.Reports.Dispatch.Shared.Regional.BatchWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Dispatch.Shared.Regional.BatchWriter.Export,
  for: Corpus.Reports.Dispatch.Shared.Regional.BatchWriter.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Dispatch.Shared.Regional.BatchWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Dispatch.Shared.Regional.BatchWriter.Export.export(record, options)}
    end
  end
end
