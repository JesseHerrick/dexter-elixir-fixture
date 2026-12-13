defprotocol Corpus.Ledger.Reports.Analytics.Archive.ChargeRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Reports.Analytics.Archive.ChargeRegistry.Export,
  for: Corpus.Ledger.Reports.Analytics.Archive.ChargeRegistry.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Reports.Analytics.Archive.ChargeRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Reports.Analytics.Archive.ChargeRegistry.Export.export(record, options)}
    end
  end
end
