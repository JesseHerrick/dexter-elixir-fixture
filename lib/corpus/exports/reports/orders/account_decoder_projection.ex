defprotocol Corpus.Reports.Orders.AccountDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Orders.AccountDecoder.Export,
  for: Corpus.Reports.Orders.AccountDecoder.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Orders.AccountDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Orders.AccountDecoder.Export.export(record, options)}
    end
  end
end
