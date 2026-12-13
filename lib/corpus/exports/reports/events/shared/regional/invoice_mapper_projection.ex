defprotocol Corpus.Reports.Events.Shared.Regional.InvoiceMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Events.Shared.Regional.InvoiceMapper.Export,
  for: Corpus.Reports.Events.Shared.Regional.InvoiceMapper.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Events.Shared.Regional.InvoiceMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Events.Shared.Regional.InvoiceMapper.Export.export(record, options)}
    end
  end
end
