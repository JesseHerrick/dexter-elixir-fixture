defprotocol Corpus.Routing.Billing.ChargeStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Billing.ChargeStore.Export,
  for: Corpus.Routing.Billing.ChargeStore.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Billing.ChargeStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Billing.ChargeStore.Export.export(record, options)}
    end
  end
end
