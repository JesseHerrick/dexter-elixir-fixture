defprotocol Corpus.Routing.Support.ClaimHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Support.ClaimHandler.Export,
  for: Corpus.Routing.Support.ClaimHandler.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Support.ClaimHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Support.ClaimHandler.Export.export(record, options)}
    end
  end
end
