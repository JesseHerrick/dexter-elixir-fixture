defprotocol Corpus.Catalog.Support.Orders.CreditValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Orders.CreditValidator.Export,
  for: Corpus.Catalog.Support.Orders.CreditValidator.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Orders.CreditValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Orders.CreditValidator.Export.export(record, options)}
    end
  end
end
