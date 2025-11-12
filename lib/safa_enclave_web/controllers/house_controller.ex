defmodule SafaEnclaveWeb.HouseController do
  use SafaEnclaveWeb, :controller

  alias SafaEnclave.Housing

  def index(conn, _params) do
    houses = Housing.list_houses()
    render(conn, :index,
      houses: houses,
      page_title: "Affordable Houses for Sale | Safa Enclave",
      meta_description: "Discover budget-friendly houses for sale in Safa Enclave. Secure, planned community living starting from 30 lacs."
    )
  end

  def show(conn, %{"slug" => slug}) do
    house = Housing.get_house_by_slug!(slug)
    price_lacs = Float.round(house.price_pkr / 100_000.0, 2)

    render(conn, :show,
      house: house,
      page_title: "House for sale at #{price_lacs} lacs | #{house.location}",
      meta_description: house.description || "House for sale at #{price_lacs} lacs in #{house.location}."
    )
  end
end

