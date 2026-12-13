defprotocol Corpus.Support.Finance.RecordWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Finance.RecordWriter.Export,
  for: Corpus.Support.Finance.RecordWriter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Finance.RecordWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Finance.RecordWriter.Export.export(record, options)}
    end
  end
end
