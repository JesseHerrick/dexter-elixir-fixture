defprotocol Corpus.Orders.Ledger.AccountCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Ledger.AccountCache.Export, for: Corpus.Orders.Ledger.AccountCache.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Ledger.AccountCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Ledger.AccountCache.Export.export(record, options)}
    end
  end
end
