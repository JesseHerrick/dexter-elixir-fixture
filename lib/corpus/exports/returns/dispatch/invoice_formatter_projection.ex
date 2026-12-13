defprotocol Corpus.Returns.Dispatch.InvoiceFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Dispatch.InvoiceFormatter.Export,
  for: Corpus.Returns.Dispatch.InvoiceFormatter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Dispatch.InvoiceFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Dispatch.InvoiceFormatter.Export.export(record, options)}
    end
  end
end
