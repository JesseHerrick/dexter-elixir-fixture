defprotocol Corpus.Inventory.Catalog.CreditRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Catalog.CreditRegistry.Export,
  for: Corpus.Inventory.Catalog.CreditRegistry.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Catalog.CreditRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Catalog.CreditRegistry.Export.export(record, options)}
    end
  end
end
