defprotocol Corpus.Finance.Regional.Archive.ClaimResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Regional.Archive.ClaimResolver.Export,
  for: Corpus.Finance.Regional.Archive.ClaimResolver.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Regional.Archive.ClaimResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Regional.Archive.ClaimResolver.Export.export(record, options)}
    end
  end
end
