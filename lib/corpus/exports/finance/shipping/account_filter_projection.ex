defprotocol Corpus.Finance.Shipping.AccountFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Shipping.AccountFilter.Export,
  for: Corpus.Finance.Shipping.AccountFilter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Shipping.AccountFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Shipping.AccountFilter.Export.export(record, options)}
    end
  end
end
