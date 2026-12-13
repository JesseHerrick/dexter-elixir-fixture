defprotocol Corpus.Returns.Pricing.InvoiceResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Pricing.InvoiceResolver.Export,
  for: Corpus.Returns.Pricing.InvoiceResolver.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Pricing.InvoiceResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Pricing.InvoiceResolver.Export.export(record, options)}
    end
  end
end
