defprotocol Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Export,
  for: Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Export.export(record, options)}
    end
  end
end
