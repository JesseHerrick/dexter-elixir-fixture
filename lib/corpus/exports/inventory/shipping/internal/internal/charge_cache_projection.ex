defprotocol Corpus.Inventory.Shipping.Internal.Internal.ChargeCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Shipping.Internal.Internal.ChargeCache.Export,
  for: Corpus.Inventory.Shipping.Internal.Internal.ChargeCache.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Shipping.Internal.Internal.ChargeCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Shipping.Internal.Internal.ChargeCache.Export.export(record, options)}
    end
  end
end
