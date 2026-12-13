defprotocol Corpus.Catalog.Returns.Billing.Internal.Analytics.RouteClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Billing.Internal.Analytics.RouteClient.Export,
  for: Corpus.Catalog.Returns.Billing.Internal.Analytics.RouteClient.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Billing.Internal.Analytics.RouteClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Returns.Billing.Internal.Analytics.RouteClient.Export.export(
         record,
         options
       )}
    end
  end
end
