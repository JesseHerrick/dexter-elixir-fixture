defprotocol Corpus.Billing.Orders.ChargeFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Orders.ChargeFormatter.Export,
  for: Corpus.Billing.Orders.ChargeFormatter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Orders.ChargeFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Orders.ChargeFormatter.Export.export(record, options)}
    end
  end
end
