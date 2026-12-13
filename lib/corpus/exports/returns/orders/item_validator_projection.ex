defprotocol Corpus.Returns.Orders.ItemValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Orders.ItemValidator.Export,
  for: Corpus.Returns.Orders.ItemValidator.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Orders.ItemValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Orders.ItemValidator.Export.export(record, options)}
    end
  end
end
