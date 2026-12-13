defprotocol Corpus.Orders.Returns.ReceiptMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Returns.ReceiptMapper.Export,
  for: Corpus.Orders.Returns.ReceiptMapper.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Returns.ReceiptMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Returns.ReceiptMapper.Export.export(record, options)}
    end
  end
end
