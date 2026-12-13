defprotocol Corpus.Catalog.Support.Returns.Regional.CreditTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Returns.Regional.CreditTracker.Export,
  for: Corpus.Catalog.Support.Returns.Regional.CreditTracker.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Returns.Regional.CreditTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Returns.Regional.CreditTracker.Export.export(record, options)}
    end
  end
end
