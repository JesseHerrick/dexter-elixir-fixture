defprotocol Corpus.Ledger.Payments.OrderStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Payments.OrderStore.Export, for: Corpus.Ledger.Payments.OrderStore.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Payments.OrderStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Payments.OrderStore.Export.export(record, options)}
    end
  end
end
