defprotocol Corpus.Ledger.Pricing.Analytics.AccountAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Pricing.Analytics.AccountAdapter.Export,
  for: Corpus.Ledger.Pricing.Analytics.AccountAdapter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Pricing.Analytics.AccountAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Pricing.Analytics.AccountAdapter.Export.export(record, options)}
    end
  end
end
