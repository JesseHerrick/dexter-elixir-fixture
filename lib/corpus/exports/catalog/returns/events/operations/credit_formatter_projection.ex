defprotocol Corpus.Catalog.Returns.Events.Operations.CreditFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Events.Operations.CreditFormatter.Export,
  for: Corpus.Catalog.Returns.Events.Operations.CreditFormatter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Events.Operations.CreditFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Returns.Events.Operations.CreditFormatter.Export.export(record, options)}
    end
  end
end
