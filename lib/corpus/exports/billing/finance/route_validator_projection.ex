defprotocol Corpus.Billing.Finance.RouteValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Finance.RouteValidator.Export,
  for: Corpus.Billing.Finance.RouteValidator.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Finance.RouteValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Finance.RouteValidator.Export.export(record, options)}
    end
  end
end
