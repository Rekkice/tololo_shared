defmodule TololoShared.Event do
  use Ash.TypedStruct,
    extensions: [AshJason.TypedStruct]

  typed_struct do
    field :id, :integer, allow_nil?: false

    field :resource, :atom,
      allow_nil?: false,
      constraints: [one_of: [:product, :collection, :variant, :product_collection]]

    field :action, :atom, allow_nil?: false, constraints: [one_of: [:create, :update, :destroy]]
    field :data, :map, allow_nil?: false
    field :occurred_at, :utc_datetime, allow_nil?: false
  end
end
