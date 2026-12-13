defprotocol Corpus.Pricing.Catalog.Archive.Operations.AddressWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Catalog.Archive.Operations.AddressWriter.Export,
  for: Corpus.Pricing.Catalog.Archive.Operations.AddressWriter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Catalog.Archive.Operations.AddressWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Catalog.Archive.Operations.AddressWriter.Export.export(record, options)}
    end
  end
end
