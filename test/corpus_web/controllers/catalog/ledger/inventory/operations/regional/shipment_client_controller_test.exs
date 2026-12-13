defmodule CorpusWeb.Catalog.Ledger.Inventory.Operations.Regional.ShipmentClient.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v155/catalogledgerinventory_shipment_client"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("shipment_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["shipment_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
