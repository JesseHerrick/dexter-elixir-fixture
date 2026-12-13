defprotocol Corpus.Catalog.Returns.Support.Archive.CreditTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Support.Archive.CreditTracker.Export,
  for: Corpus.Catalog.Returns.Support.Archive.CreditTracker.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Support.Archive.CreditTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Support.Archive.CreditTracker.Export.export(record, options)}
    end
  end
end
