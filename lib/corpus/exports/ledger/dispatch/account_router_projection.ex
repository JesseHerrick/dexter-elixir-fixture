defprotocol Corpus.Ledger.Dispatch.AccountRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Dispatch.AccountRouter.Export,
  for: Corpus.Ledger.Dispatch.AccountRouter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Dispatch.AccountRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Dispatch.AccountRouter.Export.export(record, options)}
    end
  end
end
