defprotocol Corpus.Shipping.Catalog.AccountValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Catalog.AccountValidator.Export,
  for: Corpus.Shipping.Catalog.AccountValidator.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Catalog.AccountValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Catalog.AccountValidator.Export.export(record, options)}
    end
  end
end
