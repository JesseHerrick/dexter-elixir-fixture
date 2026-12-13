defprotocol Corpus.Ledger.Returns.Shared.Regional.OrderValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Returns.Shared.Regional.OrderValidator.Export,
  for: Corpus.Ledger.Returns.Shared.Regional.OrderValidator.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Returns.Shared.Regional.OrderValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Returns.Shared.Regional.OrderValidator.Export.export(record, options)}
    end
  end
end
