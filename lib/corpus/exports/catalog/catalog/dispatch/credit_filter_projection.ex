defprotocol Corpus.Catalog.Catalog.Dispatch.CreditFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Dispatch.CreditFilter.Export,
  for: Corpus.Catalog.Catalog.Dispatch.CreditFilter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Dispatch.CreditFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Catalog.Dispatch.CreditFilter.Export.export(record, options)}
    end
  end
end
