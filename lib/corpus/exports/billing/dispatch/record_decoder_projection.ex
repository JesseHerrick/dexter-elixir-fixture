defprotocol Corpus.Billing.Dispatch.RecordDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Dispatch.RecordDecoder.Export,
  for: Corpus.Billing.Dispatch.RecordDecoder.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Dispatch.RecordDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Dispatch.RecordDecoder.Export.export(record, options)}
    end
  end
end
