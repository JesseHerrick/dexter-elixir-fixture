defprotocol Corpus.Reports.Inventory.CartClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Inventory.CartClient.Export,
  for: Corpus.Reports.Inventory.CartClient.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Inventory.CartClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Inventory.CartClient.Export.export(record, options)}
    end
  end
end
