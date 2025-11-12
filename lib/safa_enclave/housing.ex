defmodule SafaEnclave.Housing do
  @moduledoc """
  Housing context: manages `House` and `Plot` listings.
  """

  import Ecto.Query, warn: false
  alias SafaEnclave.Repo

  alias SafaEnclave.Housing.{House, Plot}

  # Houses
  def list_houses do
    from(h in House, order_by: [desc: h.inserted_at])
    |> Repo.all()
  end

  def get_house_by_slug!(slug) when is_binary(slug) do
    Repo.get_by!(House, slug: slug)
  end

  def create_house(attrs) when is_map(attrs) do
    %House{}
    |> House.changeset(attrs)
    |> Repo.insert()
  end

  # Plots
  def list_plots do
    from(p in Plot, order_by: [desc: p.inserted_at])
    |> Repo.all()
  end

  def get_plot_by_slug!(slug) when is_binary(slug) do
    Repo.get_by!(Plot, slug: slug)
  end

  def create_plot(attrs) when is_map(attrs) do
    %Plot{}
    |> Plot.changeset(attrs)
    |> Repo.insert()
  end
end

