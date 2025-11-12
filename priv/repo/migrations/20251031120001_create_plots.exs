defmodule SafaEnclave.Repo.Migrations.CreatePlots do
  use Ecto.Migration

  def change do
    create table(:plots, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :title, :string, null: false
      add :slug, :string, null: false
      add :description, :text
      add :price_pkr, :bigint, null: false
      add :size_marla, :float, null: false
      add :location, :string, null: false

      timestamps()
    end

    create unique_index(:plots, [:slug])
    create index(:plots, [:price_pkr])
    create index(:plots, [:location])
  end
end

