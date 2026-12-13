defprotocol Corpus.Catalog.Dispatch.Dispatch.CreditFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Dispatch.CreditFormatter.Export,
  for: Corpus.Catalog.Dispatch.Dispatch.CreditFormatter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Dispatch.CreditFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Dispatch.CreditFormatter.Export.export(record, options)}
    end
  end
end
