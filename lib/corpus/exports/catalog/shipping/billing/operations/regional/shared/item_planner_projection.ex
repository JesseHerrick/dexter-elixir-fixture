defprotocol Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Export,
  for: Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Export.export(
         record,
         options
       )}
    end
  end
end
