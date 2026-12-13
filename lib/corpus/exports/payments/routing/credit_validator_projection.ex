defprotocol Corpus.Payments.Routing.CreditValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Routing.CreditValidator.Export,
  for: Corpus.Payments.Routing.CreditValidator.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Routing.CreditValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Routing.CreditValidator.Export.export(record, options)}
    end
  end
end
