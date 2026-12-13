defprotocol Corpus.Catalog.Routing.Ledger.AddressWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Ledger.AddressWriter.Export,
  for: Corpus.Catalog.Routing.Ledger.AddressWriter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Ledger.AddressWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Routing.Ledger.AddressWriter.Export.export(record, options)}
    end
  end
end
