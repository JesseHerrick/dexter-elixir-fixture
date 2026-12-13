defprotocol Corpus.Payments.Billing.Analytics.Internal.OrderResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Billing.Analytics.Internal.OrderResolver.Export,
  for: Corpus.Payments.Billing.Analytics.Internal.OrderResolver.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Billing.Analytics.Internal.OrderResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Billing.Analytics.Internal.OrderResolver.Export.export(record, options)}
    end
  end
end
