defprotocol Corpus.Sales.Orders.ReceiptValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Orders.ReceiptValidator.Export,
  for: Corpus.Sales.Orders.ReceiptValidator.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Orders.ReceiptValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Orders.ReceiptValidator.Export.export(record, options)}
    end
  end
end
