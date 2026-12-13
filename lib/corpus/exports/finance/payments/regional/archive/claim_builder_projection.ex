defprotocol Corpus.Finance.Payments.Regional.Archive.ClaimBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Payments.Regional.Archive.ClaimBuilder.Export,
  for: Corpus.Finance.Payments.Regional.Archive.ClaimBuilder.Schema do
  def export(%{id: id, claim_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Payments.Regional.Archive.ClaimBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Payments.Regional.Archive.ClaimBuilder.Export.export(record, options)}
    end
  end
end
