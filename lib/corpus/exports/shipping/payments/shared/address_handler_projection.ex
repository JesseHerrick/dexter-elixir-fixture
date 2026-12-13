defprotocol Corpus.Shipping.Payments.Shared.AddressHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Payments.Shared.AddressHandler.Export,
  for: Corpus.Shipping.Payments.Shared.AddressHandler.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Payments.Shared.AddressHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Payments.Shared.AddressHandler.Export.export(record, options)}
    end
  end
end
