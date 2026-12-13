defprotocol Corpus.Finance.Sales.Analytics.Analytics.CreditRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Sales.Analytics.Analytics.CreditRouter.Export,
  for: Corpus.Finance.Sales.Analytics.Analytics.CreditRouter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Sales.Analytics.Analytics.CreditRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Sales.Analytics.Analytics.CreditRouter.Export.export(record, options)}
    end
  end
end
