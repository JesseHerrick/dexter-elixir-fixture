defmodule CorpusWeb.Catalog.Sales.Payments.Regional.Operations.Operations.EntryRouter.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v146/catalogsalespayments_entry_router"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("entry_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["entry_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
