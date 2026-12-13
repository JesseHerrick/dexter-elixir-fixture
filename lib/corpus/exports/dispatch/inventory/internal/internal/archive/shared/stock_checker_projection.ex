defprotocol Corpus.Dispatch.Inventory.Internal.Internal.Archive.Shared.StockChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Inventory.Internal.Internal.Archive.Shared.StockChecker.Export,
  for: Corpus.Dispatch.Inventory.Internal.Internal.Archive.Shared.StockChecker.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Inventory.Internal.Internal.Archive.Shared.StockChecker.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Dispatch.Inventory.Internal.Internal.Archive.Shared.StockChecker.Export.export(
         record,
         options
       )}
    end
  end
end
