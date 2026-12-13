defprotocol Corpus.Finance.Reports.Operations.Shared.CreditRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Reports.Operations.Shared.CreditRegistry.Export,
  for: Corpus.Finance.Reports.Operations.Shared.CreditRegistry.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Reports.Operations.Shared.CreditRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Reports.Operations.Shared.CreditRegistry.Export.export(record, options)}
    end
  end
end
