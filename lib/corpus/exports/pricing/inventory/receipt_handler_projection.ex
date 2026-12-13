defprotocol Corpus.Pricing.Inventory.ReceiptHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Inventory.ReceiptHandler.Export,
  for: Corpus.Pricing.Inventory.ReceiptHandler.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Inventory.ReceiptHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Inventory.ReceiptHandler.Export.export(record, options)}
    end
  end
end
