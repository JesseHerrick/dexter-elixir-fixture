defprotocol Corpus.Routing.Billing.ItemRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Billing.ItemRouter.Export, for: Corpus.Routing.Billing.ItemRouter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Billing.ItemRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Billing.ItemRouter.Export.export(record, options)}
    end
  end
end
