defprotocol Corpus.Shipping.Inventory.ReceiptRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Inventory.ReceiptRegistry.Export,
  for: Corpus.Shipping.Inventory.ReceiptRegistry.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Inventory.ReceiptRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Inventory.ReceiptRegistry.Export.export(record, options)}
    end
  end
end
