defmodule CorpusWeb.Catalog.Finance.Finance.Analytics.Analytics.RecordResolver.ControllerTest do
  use CorpusWeb.ConnCase, async: true
  @path "/api/v138/catalogfinancefinance_record_resolver"

  test "round trips a record through the router", %{conn: conn} do
    attrs = Corpus.Fixtures.attrs("record_key")
    %{"id" => id} = conn |> post(@path, attrs) |> json_response(201)
    key = attrs["record_key"]
    assert %{"id" => ^id, "key" => ^key} = conn |> get(@path <> "/" <> key) |> json_response(200)
  end

  test "rejects an empty request", %{conn: conn} do
    assert %{"error" => _} = conn |> post(@path, %{}) |> json_response(422)
  end
end
