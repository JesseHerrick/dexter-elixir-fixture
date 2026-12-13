defprotocol Corpus.Catalog.Reports.Ledger.AddressDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Ledger.AddressDecoder.Export,
  for: Corpus.Catalog.Reports.Ledger.AddressDecoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Ledger.AddressDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Reports.Ledger.AddressDecoder.Export.export(record, options)}
    end
  end
end
