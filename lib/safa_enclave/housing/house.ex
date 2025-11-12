defmodule SafaEnclave.Housing.House do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "houses" do
    field :title, :string
    field :slug, :string
    field :description, :string
    field :price_pkr, :integer
    field :bedrooms, :integer
    field :bathrooms, :integer
    field :area_sqft, :integer
    field :location, :string

    timestamps()
  end

  @doc false
  def changeset(house, attrs) do
    house
    |> cast(attrs, [:title, :slug, :description, :price_pkr, :bedrooms, :bathrooms, :area_sqft, :location])
    |> validate_required([:title, :slug, :price_pkr, :location])
    |> validate_number(:price_pkr, greater_than: 0)
    |> validate_length(:slug, min: 3)
    |> unique_constraint(:slug)
  end
end
