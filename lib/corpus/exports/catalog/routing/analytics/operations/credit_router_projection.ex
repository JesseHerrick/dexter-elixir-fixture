defprotocol Corpus.Catalog.Routing.Analytics.Operations.CreditRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Analytics.Operations.CreditRouter.Export,
  for: Corpus.Catalog.Routing.Analytics.Operations.CreditRouter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Analytics.Operations.CreditRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Routing.Analytics.Operations.CreditRouter.Export.export(record, options)}
    end
  end
end
