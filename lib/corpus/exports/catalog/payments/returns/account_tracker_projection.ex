defprotocol Corpus.Catalog.Payments.Returns.AccountTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Returns.AccountTracker.Export,
  for: Corpus.Catalog.Payments.Returns.AccountTracker.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Returns.AccountTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Returns.AccountTracker.Export.export(record, options)}
    end
  end
end
