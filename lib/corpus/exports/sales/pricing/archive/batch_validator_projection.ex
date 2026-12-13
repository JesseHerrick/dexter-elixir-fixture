defprotocol Corpus.Sales.Pricing.Archive.BatchValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Pricing.Archive.BatchValidator.Export,
  for: Corpus.Sales.Pricing.Archive.BatchValidator.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Pricing.Archive.BatchValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Pricing.Archive.BatchValidator.Export.export(record, options)}
    end
  end
end
