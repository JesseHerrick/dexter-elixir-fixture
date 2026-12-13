defmodule Corpus.Fixtures do
  def attrs(field) do
    path = Application.app_dir(:corpus, "priv/fixtures/record.json")
    %{"priority" => priority, "key" => key} = path |> File.read!() |> Jason.decode!()
    %{field => "#{key}-#{System.unique_integer([:positive])}", "priority" => priority}
  end
end
