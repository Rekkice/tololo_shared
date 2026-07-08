defmodule TololoSharedTest do
  use ExUnit.Case
  doctest TololoShared

  test "greets the world" do
    assert TololoShared.hello() == :world
  end
end
