defprotocol Corpus.Routing.Shipping.Shared.CreditStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Shipping.Shared.CreditStore.Export,
  for: Corpus.Routing.Shipping.Shared.CreditStore.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Shipping.Shared.CreditStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Shipping.Shared.CreditStore.Export.export(record, options)}
    end
  end
end
