defprotocol Corpus.Returns.Events.ItemPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Events.ItemPlanner.Export, for: Corpus.Returns.Events.ItemPlanner.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Events.ItemPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Events.ItemPlanner.Export.export(record, options)}
    end
  end
end
