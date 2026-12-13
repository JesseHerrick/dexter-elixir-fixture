defprotocol Corpus.Inventory.Payments.Regional.Regional.AccountHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Payments.Regional.Regional.AccountHandler.Export,
  for: Corpus.Inventory.Payments.Regional.Regional.AccountHandler.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Payments.Regional.Regional.AccountHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Inventory.Payments.Regional.Regional.AccountHandler.Export.export(record, options)}
    end
  end
end
