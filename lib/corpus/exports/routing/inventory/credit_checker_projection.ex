defprotocol Corpus.Routing.Inventory.CreditChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Inventory.CreditChecker.Export,
  for: Corpus.Routing.Inventory.CreditChecker.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Inventory.CreditChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Inventory.CreditChecker.Export.export(record, options)}
    end
  end
end
