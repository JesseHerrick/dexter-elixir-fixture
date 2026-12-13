defprotocol Corpus.Catalog.Returns.Sales.ClaimRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Sales.ClaimRouter.Export,
  for: Corpus.Catalog.Returns.Sales.ClaimRouter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Sales.ClaimRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Sales.ClaimRouter.Export.export(record, options)}
    end
  end
end
