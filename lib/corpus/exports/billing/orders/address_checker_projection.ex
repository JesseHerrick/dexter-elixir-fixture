defprotocol Corpus.Billing.Orders.AddressChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Orders.AddressChecker.Export,
  for: Corpus.Billing.Orders.AddressChecker.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Orders.AddressChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Orders.AddressChecker.Export.export(record, options)}
    end
  end
end
