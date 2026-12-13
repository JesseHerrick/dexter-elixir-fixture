defprotocol Corpus.Inventory.Support.Operations.InvoiceDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Support.Operations.InvoiceDecoder.Export,
  for: Corpus.Inventory.Support.Operations.InvoiceDecoder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Support.Operations.InvoiceDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Support.Operations.InvoiceDecoder.Export.export(record, options)}
    end
  end
end
