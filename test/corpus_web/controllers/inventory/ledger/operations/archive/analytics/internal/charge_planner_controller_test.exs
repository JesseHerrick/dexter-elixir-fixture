defmodule CorpusWeb.Inventory.Ledger.Operations.Archive.Analytics.Internal.ChargePlanner.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v19/inventoryledger_charge_planner"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("charge_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["charge_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
