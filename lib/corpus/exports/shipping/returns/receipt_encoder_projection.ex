defprotocol Corpus.Shipping.Returns.ReceiptEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Returns.ReceiptEncoder.Export,
  for: Corpus.Shipping.Returns.ReceiptEncoder.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Returns.ReceiptEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Returns.ReceiptEncoder.Export.export(record, options)}
    end
  end
end
