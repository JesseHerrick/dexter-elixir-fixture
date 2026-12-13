defprotocol Corpus.Billing.Ledger.Shared.Operations.CartStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Ledger.Shared.Operations.CartStore.Export,
  for: Corpus.Billing.Ledger.Shared.Operations.CartStore.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Ledger.Shared.Operations.CartStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Ledger.Shared.Operations.CartStore.Export.export(record, options)}
    end
  end
end
