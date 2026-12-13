defprotocol Corpus.Dispatch.Returns.Regional.CartPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Returns.Regional.CartPlanner.Export,
  for: Corpus.Dispatch.Returns.Regional.CartPlanner.Schema do
  def export(%{id: id, cart_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Returns.Regional.CartPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Returns.Regional.CartPlanner.Export.export(record, options)}
    end
  end
end
