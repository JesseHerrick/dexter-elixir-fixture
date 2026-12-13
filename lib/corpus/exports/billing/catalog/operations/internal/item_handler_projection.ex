defprotocol Corpus.Billing.Catalog.Operations.Internal.ItemHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Catalog.Operations.Internal.ItemHandler.Export,
  for: Corpus.Billing.Catalog.Operations.Internal.ItemHandler.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Catalog.Operations.Internal.ItemHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Catalog.Operations.Internal.ItemHandler.Export.export(record, options)}
    end
  end
end
