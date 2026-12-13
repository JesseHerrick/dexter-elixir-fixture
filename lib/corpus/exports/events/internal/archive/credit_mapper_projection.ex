defprotocol Corpus.Events.Internal.Archive.CreditMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Internal.Archive.CreditMapper.Export,
  for: Corpus.Events.Internal.Archive.CreditMapper.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Internal.Archive.CreditMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Internal.Archive.CreditMapper.Export.export(record, options)}
    end
  end
end
