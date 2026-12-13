defprotocol Corpus.Inventory.Sales.Internal.Analytics.Regional.CartTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Sales.Internal.Analytics.Regional.CartTracker.Export,
  for: Corpus.Inventory.Sales.Internal.Analytics.Regional.CartTracker.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Sales.Internal.Analytics.Regional.CartTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Inventory.Sales.Internal.Analytics.Regional.CartTracker.Export.export(
         record,
         options
       )}
    end
  end
end
