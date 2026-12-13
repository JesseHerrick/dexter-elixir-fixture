defprotocol Corpus.Catalog.Orders.Catalog.Internal.CreditCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Catalog.Internal.CreditCache.Export,
  for: Corpus.Catalog.Orders.Catalog.Internal.CreditCache.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Catalog.Internal.CreditCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Orders.Catalog.Internal.CreditCache.Export.export(record, options)}
    end
  end
end
