defprotocol Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Export,
  for: Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Reports.Pricing.Archive.Operations.Operations.Operations.CartHandler.Export.export(
         record,
         options
       )}
    end
  end
end
