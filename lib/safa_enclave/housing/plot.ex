defmodule SafaEnclave.Housing.Plot do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "plots" do
    field :title, :string
    field :slug, :string
    field :description, :string
    field :price_pkr, :integer
    field :size_marla, :float
    field :location, :string

    timestamps()
  end

  @doc false
  def changeset(plot, attrs) do
    plot
    |> cast(attrs, [:title, :slug, :description, :price_pkr, :size_marla, :location])
    |> validate_required([:title, :slug, :price_pkr, :size_marla, :location])
    |> validate_number(:price_pkr, greater_than: 0)
    |> validate_number(:size_marla, greater_than: 0)
    |> validate_length(:slug, min: 3)
    |> unique_constraint(:slug)
  end
end

