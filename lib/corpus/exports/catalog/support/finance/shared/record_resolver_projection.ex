defprotocol Corpus.Catalog.Support.Finance.Shared.RecordResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Finance.Shared.RecordResolver.Export,
  for: Corpus.Catalog.Support.Finance.Shared.RecordResolver.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Finance.Shared.RecordResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Finance.Shared.RecordResolver.Export.export(record, options)}
    end
  end
end
