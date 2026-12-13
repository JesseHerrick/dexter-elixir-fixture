defprotocol Corpus.Catalog.Shipping.Dispatch.CreditWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Dispatch.CreditWriter.Export,
  for: Corpus.Catalog.Shipping.Dispatch.CreditWriter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Dispatch.CreditWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Shipping.Dispatch.CreditWriter.Export.export(record, options)}
    end
  end
end
