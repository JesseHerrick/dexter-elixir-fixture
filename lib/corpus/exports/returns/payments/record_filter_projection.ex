defprotocol Corpus.Returns.Payments.RecordFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Payments.RecordFilter.Export,
  for: Corpus.Returns.Payments.RecordFilter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Payments.RecordFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Payments.RecordFilter.Export.export(record, options)}
    end
  end
end
