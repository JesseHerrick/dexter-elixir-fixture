defprotocol Corpus.Payments.Pricing.Archive.Archive.RecordResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Pricing.Archive.Archive.RecordResolver.Export,
  for: Corpus.Payments.Pricing.Archive.Archive.RecordResolver.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Pricing.Archive.Archive.RecordResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Pricing.Archive.Archive.RecordResolver.Export.export(record, options)}
    end
  end
end
