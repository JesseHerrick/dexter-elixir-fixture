defprotocol Corpus.Inventory.Payments.Shared.CreditFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Payments.Shared.CreditFormatter.Export,
  for: Corpus.Inventory.Payments.Shared.CreditFormatter.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Payments.Shared.CreditFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Payments.Shared.CreditFormatter.Export.export(record, options)}
    end
  end
end
