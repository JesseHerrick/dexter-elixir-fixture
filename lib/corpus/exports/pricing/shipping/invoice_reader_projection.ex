defprotocol Corpus.Pricing.Shipping.InvoiceReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Shipping.InvoiceReader.Export,
  for: Corpus.Pricing.Shipping.InvoiceReader.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Shipping.InvoiceReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Shipping.InvoiceReader.Export.export(record, options)}
    end
  end
end
