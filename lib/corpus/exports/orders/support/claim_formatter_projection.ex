defprotocol Corpus.Orders.Support.ClaimFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Support.ClaimFormatter.Export,
  for: Corpus.Orders.Support.ClaimFormatter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Support.ClaimFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Support.ClaimFormatter.Export.export(record, options)}
    end
  end
end
