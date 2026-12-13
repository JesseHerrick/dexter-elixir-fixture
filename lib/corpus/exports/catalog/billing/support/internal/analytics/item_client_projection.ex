defprotocol Corpus.Catalog.Billing.Support.Internal.Analytics.ItemClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Billing.Support.Internal.Analytics.ItemClient.Export,
  for: Corpus.Catalog.Billing.Support.Internal.Analytics.ItemClient.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Billing.Support.Internal.Analytics.ItemClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Billing.Support.Internal.Analytics.ItemClient.Export.export(record, options)}
    end
  end
end
