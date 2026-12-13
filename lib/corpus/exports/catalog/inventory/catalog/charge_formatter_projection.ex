defprotocol Corpus.Catalog.Inventory.Catalog.ChargeFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Catalog.ChargeFormatter.Export,
  for: Corpus.Catalog.Inventory.Catalog.ChargeFormatter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Catalog.ChargeFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Catalog.ChargeFormatter.Export.export(record, options)}
    end
  end
end
