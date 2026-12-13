defmodule CorpusWeb.Catalog.Catalog.Finance.Internal.Operations.Regional.RouteMapper.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v88/catalogcatalogfinance_route_mapper"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("route_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["route_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
