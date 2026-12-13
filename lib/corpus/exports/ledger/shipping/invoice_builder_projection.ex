defprotocol Corpus.Ledger.Shipping.InvoiceBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Shipping.InvoiceBuilder.Export,
  for: Corpus.Ledger.Shipping.InvoiceBuilder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Shipping.InvoiceBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Shipping.InvoiceBuilder.Export.export(record, options)}
    end
  end
end
