defprotocol Corpus.Ledger.Reports.Archive.CreditEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Reports.Archive.CreditEncoder.Export,
  for: Corpus.Ledger.Reports.Archive.CreditEncoder.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Reports.Archive.CreditEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Reports.Archive.CreditEncoder.Export.export(record, options)}
    end
  end
end
