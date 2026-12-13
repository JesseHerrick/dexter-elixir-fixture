defprotocol Corpus.Orders.Shipping.Analytics.AccountStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Shipping.Analytics.AccountStore.Export,
  for: Corpus.Orders.Shipping.Analytics.AccountStore.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Shipping.Analytics.AccountStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Shipping.Analytics.AccountStore.Export.export(record, options)}
    end
  end
end
