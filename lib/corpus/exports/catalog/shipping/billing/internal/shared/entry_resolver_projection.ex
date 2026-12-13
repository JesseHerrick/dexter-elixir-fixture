defprotocol Corpus.Catalog.Shipping.Billing.Internal.Shared.EntryResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Billing.Internal.Shared.EntryResolver.Export,
  for: Corpus.Catalog.Shipping.Billing.Internal.Shared.EntryResolver.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Billing.Internal.Shared.EntryResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Shipping.Billing.Internal.Shared.EntryResolver.Export.export(
         record,
         options
       )}
    end
  end
end
