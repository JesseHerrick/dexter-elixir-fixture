defprotocol Corpus.Catalog.Reports.Support.Internal.ChargeAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Support.Internal.ChargeAdapter.Export,
  for: Corpus.Catalog.Reports.Support.Internal.ChargeAdapter.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Support.Internal.ChargeAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Reports.Support.Internal.ChargeAdapter.Export.export(record, options)}
    end
  end
end
