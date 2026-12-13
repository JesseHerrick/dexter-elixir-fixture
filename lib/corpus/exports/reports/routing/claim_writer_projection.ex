defprotocol Corpus.Reports.Routing.ClaimWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Routing.ClaimWriter.Export,
  for: Corpus.Reports.Routing.ClaimWriter.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Routing.ClaimWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Routing.ClaimWriter.Export.export(record, options)}
    end
  end
end
