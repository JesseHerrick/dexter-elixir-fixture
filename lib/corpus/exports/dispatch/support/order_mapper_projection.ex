defprotocol Corpus.Dispatch.Support.OrderMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Support.OrderMapper.Export,
  for: Corpus.Dispatch.Support.OrderMapper.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Support.OrderMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Support.OrderMapper.Export.export(record, options)}
    end
  end
end
