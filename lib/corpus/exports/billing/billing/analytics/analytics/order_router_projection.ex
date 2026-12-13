defprotocol Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Export,
  for: Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Export.export(record, options)}
    end
  end
end
