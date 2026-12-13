defprotocol Corpus.Sales.Finance.CreditResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Finance.CreditResolver.Export,
  for: Corpus.Sales.Finance.CreditResolver.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Finance.CreditResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Finance.CreditResolver.Export.export(record, options)}
    end
  end
end
