defprotocol Corpus.Catalog.Sales.Pricing.Archive.ChargeBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Pricing.Archive.ChargeBuilder.Export,
  for: Corpus.Catalog.Sales.Pricing.Archive.ChargeBuilder.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Pricing.Archive.ChargeBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Sales.Pricing.Archive.ChargeBuilder.Export.export(record, options)}
    end
  end
end
