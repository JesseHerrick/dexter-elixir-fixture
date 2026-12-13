defprotocol Corpus.Catalog.Orders.Dispatch.Archive.AccountClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Dispatch.Archive.AccountClient.Export,
  for: Corpus.Catalog.Orders.Dispatch.Archive.AccountClient.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Dispatch.Archive.AccountClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Orders.Dispatch.Archive.AccountClient.Export.export(record, options)}
    end
  end
end
