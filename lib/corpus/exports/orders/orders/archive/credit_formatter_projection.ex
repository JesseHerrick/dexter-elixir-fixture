defprotocol Corpus.Orders.Orders.Archive.CreditFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Orders.Archive.CreditFormatter.Export,
  for: Corpus.Orders.Orders.Archive.CreditFormatter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Orders.Archive.CreditFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Orders.Archive.CreditFormatter.Export.export(record, options)}
    end
  end
end
