defprotocol Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Export,
  for: Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Export.export(record, options)}
    end
  end
end
