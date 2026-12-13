defprotocol Corpus.Pricing.Pricing.Operations.InvoiceFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Pricing.Operations.InvoiceFilter.Export,
  for: Corpus.Pricing.Pricing.Operations.InvoiceFilter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Pricing.Operations.InvoiceFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Pricing.Operations.InvoiceFilter.Export.export(record, options)}
    end
  end
end
