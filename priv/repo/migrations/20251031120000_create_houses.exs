defmodule SafaEnclave.Repo.Migrations.CreateHouses do
  use Ecto.Migration

  def change do
    create table(:houses, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :title, :string, null: false
      add :slug, :string, null: false
      add :description, :text
      add :price_pkr, :bigint, null: false
      add :bedrooms, :integer
      add :bathrooms, :integer
      add :area_sqft, :integer
      add :location, :string, null: false

      timestamps()
    end

    create unique_index(:houses, [:slug])
    create index(:houses, [:price_pkr])
    create index(:houses, [:location])
  end
end

