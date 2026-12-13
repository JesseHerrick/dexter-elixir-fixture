defprotocol Corpus.Ledger.Ledger.Regional.ChargeChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Ledger.Regional.ChargeChecker.Export,
  for: Corpus.Ledger.Ledger.Regional.ChargeChecker.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Ledger.Regional.ChargeChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Ledger.Regional.ChargeChecker.Export.export(record, options)}
    end
  end
end
