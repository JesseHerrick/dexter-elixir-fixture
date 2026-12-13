defmodule Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.Processor do
  use GenServer
  alias Corpus.Sales.Dispatch.Operations.Analytics.Operations.ShipmentRegistry.{Context, Export}

  def start_link(opts), do: GenServer.start_link(__MODULE__, opts)
  def snapshot(pid), do: GenServer.call(pid, :snapshot)

  @impl true
  def init(opts), do: {:ok, %{limit: Keyword.get(opts, :limit, 47), items: []}}

  @impl true
  def handle_cast({:ingest, attrs}, %{items: items, limit: limit} = state) do
    case Context.submit(attrs) do
      {:ok, {_, record}} -> {:noreply, %{state | items: Enum.take([record.id | items], limit)}}
      {:error, _} -> {:noreply, state}
    end
  end

  @impl true
  def handle_call(:snapshot, _from, state), do: {:reply, state.items, state}

  def handle_call({:export, record}, _from, state),
    do: {:reply, Export.export(record, %{}), state}
end
