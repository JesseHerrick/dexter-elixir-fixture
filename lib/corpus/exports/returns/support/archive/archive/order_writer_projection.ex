defprotocol Corpus.Returns.Support.Archive.Archive.OrderWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Support.Archive.Archive.OrderWriter.Export,
  for: Corpus.Returns.Support.Archive.Archive.OrderWriter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Support.Archive.Archive.OrderWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Support.Archive.Archive.OrderWriter.Export.export(record, options)}
    end
  end
end
