defmodule SafaEnclaveWeb.PlotController do
  use SafaEnclaveWeb, :controller

  alias SafaEnclave.Housing

  def index(conn, _params) do
    plots = Housing.list_plots()
    render(conn, :index,
      plots: plots,
      page_title: "Affordable Plots for Sale | Safa Enclave",
      meta_description: "Explore cheap residential plots in Safa Enclave. Plots for sale starting from 10 lacs with flexible installments."
    )
  end

  def show(conn, %{"slug" => slug}) do
    plot = Housing.get_plot_by_slug!(slug)
    price_lacs = Float.round(plot.price_pkr / 100_000.0, 2)

    render(conn, :show,
      plot: plot,
      page_title: "Plot for sale at #{price_lacs} lacs | #{plot.location}",
      meta_description: plot.description || "Plot for sale at #{price_lacs} lacs in #{plot.location}."
    )
  end
end

