defprotocol Corpus.Routing.Orders.ClaimAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Orders.ClaimAdapter.Export,
  for: Corpus.Routing.Orders.ClaimAdapter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Orders.ClaimAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Orders.ClaimAdapter.Export.export(record, options)}
    end
  end
end
