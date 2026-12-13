defmodule Corpus.Catalog.Shared.TicketReader.ProcessorTest do
  use ExUnit.Case, async: true
  alias Corpus.Catalog.Shared.TicketReader.{Context, Processor}

  test "retains the newest two accepted records and ignores malformed input" do
    pid = start_supervised!({Processor, limit: 2})

    keys =
      for _ <- 1..3 do
        attrs = Corpus.Fixtures.attrs("ticket_key")
        GenServer.cast(pid, {:ingest, attrs})
        attrs["ticket_key"]
      end

    GenServer.cast(pid, {:ingest, %{}})
    # This synchronous request follows the casts from the same process.
    assert [latest, previous] = Processor.snapshot(pid)
    assert {:ok, %{id: ^latest}} = Context.lookup(List.last(keys))
    assert {:ok, %{id: ^previous}} = Context.lookup(Enum.at(keys, 1))
  end
end
