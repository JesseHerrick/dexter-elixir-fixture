defprotocol Corpus.Events.Events.ClaimPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Events.ClaimPlanner.Export, for: Corpus.Events.Events.ClaimPlanner.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Events.ClaimPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Events.ClaimPlanner.Export.export(record, options)}
    end
  end
end
