defprotocol Corpus.Payments.Finance.Analytics.Shared.CreditAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Finance.Analytics.Shared.CreditAdapter.Export,
  for: Corpus.Payments.Finance.Analytics.Shared.CreditAdapter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Finance.Analytics.Shared.CreditAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Finance.Analytics.Shared.CreditAdapter.Export.export(record, options)}
    end
  end
end
