defprotocol Corpus.Returns.Ledger.AccountFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Ledger.AccountFilter.Export,
  for: Corpus.Returns.Ledger.AccountFilter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Ledger.AccountFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Ledger.AccountFilter.Export.export(record, options)}
    end
  end
end
