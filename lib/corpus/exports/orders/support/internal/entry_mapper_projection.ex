defprotocol Corpus.Orders.Support.Internal.EntryMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Support.Internal.EntryMapper.Export,
  for: Corpus.Orders.Support.Internal.EntryMapper.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Support.Internal.EntryMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Support.Internal.EntryMapper.Export.export(record, options)}
    end
  end
end
