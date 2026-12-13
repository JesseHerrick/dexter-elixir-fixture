ExUnit.start()

defmodule Corpus.Navigation.Tagged do
  defmacro __using__(tag: tag) do
    quote do
      def tag(), do: unquote(tag)
    end
  end
end

defmodule Corpus.Navigation.Dispatch do
  use Corpus.Navigation.Tagged, tag: :live

  # Keep the inner module inline to exercise the boundary before the outer submit/1.
  defmodule Preview,
    do:
      (
        use Corpus.Navigation.Tagged, tag: :preview
        def submit(value), do: {tag(), value}
        def run(value), do: submit(value)
      )

  def submit(value)
      when is_binary(value) and
             byte_size(value) > 0 do
    {tag(), value}
  end

  def run(value), do: submit(value)
end

defmodule Corpus.Navigation.ModuleScopeTest do
  use ExUnit.Case, async: true
  alias Corpus.Navigation.Dispatch
  alias Corpus.Navigation.Dispatch.Preview

  test "each local submit uses its own module's tag" do
    assert Dispatch.run("ticket") == {:live, "ticket"}
    assert Preview.run("ticket") == {:preview, "ticket"}
  end

  test "split calls resolve to the same definitions as local calls" do
    # Preserve both line breaks around the dot for the rename benchmark.
    live = Dispatch
      .submit("ticket")

    preview = "ticket" |> Preview.
      submit()

    assert live == Dispatch.run("ticket")
    assert preview == Preview.run("ticket")
  end
end
