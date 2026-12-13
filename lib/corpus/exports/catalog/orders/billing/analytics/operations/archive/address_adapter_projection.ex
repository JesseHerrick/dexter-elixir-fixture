defprotocol Corpus.Catalog.Orders.Billing.Analytics.Operations.Archive.AddressAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Billing.Analytics.Operations.Archive.AddressAdapter.Export,
  for: Corpus.Catalog.Orders.Billing.Analytics.Operations.Archive.AddressAdapter.Schema do
  def export(%{id: id, address_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Billing.Analytics.Operations.Archive.AddressAdapter.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Orders.Billing.Analytics.Operations.Archive.AddressAdapter.Export.export(
         record,
         options
       )}
    end
  end
end
