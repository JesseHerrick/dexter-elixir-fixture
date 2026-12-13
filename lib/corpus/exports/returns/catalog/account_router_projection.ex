defprotocol Corpus.Returns.Catalog.AccountRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Catalog.AccountRouter.Export,
  for: Corpus.Returns.Catalog.AccountRouter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Catalog.AccountRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Catalog.AccountRouter.Export.export(record, options)}
    end
  end
end
