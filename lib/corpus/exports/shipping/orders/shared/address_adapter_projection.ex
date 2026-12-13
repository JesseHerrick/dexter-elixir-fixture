defprotocol Corpus.Shipping.Orders.Shared.AddressAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Orders.Shared.AddressAdapter.Export,
  for: Corpus.Shipping.Orders.Shared.AddressAdapter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Orders.Shared.AddressAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Orders.Shared.AddressAdapter.Export.export(record, options)}
    end
  end
end
