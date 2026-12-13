defprotocol Corpus.Ledger.Pricing.RecordAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Pricing.RecordAdapter.Export,
  for: Corpus.Ledger.Pricing.RecordAdapter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Pricing.RecordAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Pricing.RecordAdapter.Export.export(record, options)}
    end
  end
end
