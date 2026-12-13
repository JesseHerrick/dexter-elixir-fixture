defprotocol Corpus.Pricing.Returns.Analytics.CreditChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Returns.Analytics.CreditChecker.Export,
  for: Corpus.Pricing.Returns.Analytics.CreditChecker.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Returns.Analytics.CreditChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Returns.Analytics.CreditChecker.Export.export(record, options)}
    end
  end
end
