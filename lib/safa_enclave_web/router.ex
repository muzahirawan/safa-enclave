defmodule SafaEnclaveWeb.Router do
  use SafaEnclaveWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {SafaEnclaveWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", SafaEnclaveWeb do
    pipe_through :browser

    get "/", PageController, :home
    # SEO-friendly resources
    get "/houses", HouseController, :index
    get "/houses/:slug", HouseController, :show
    get "/plots", PlotController, :index
    get "/plots/:slug", PlotController, :show

    # SEO-optimized keyword pages - Plots
    get "/plot-for-sale-in-lahore", SeoController, :plot_for_sale_in_lahore
    get "/plots-for-sale-in-lahore", SeoController, :plots_for_sale_in_lahore
    get "/cheap-plot-for-sale-in-lahore", SeoController, :cheap_plot_for_sale_in_lahore
    get "/affordable-plots-for-sale-in-lahore", SeoController, :affordable_plots_for_sale_in_lahore
    get "/residential-plots-for-sale-in-lahore", SeoController, :residential_plots_for_sale_in_lahore
    get "/plot-on-installments", SeoController, :plot_on_installments
    get "/plot-on-installments-for-sale-in-lahore", SeoController, :plot_on_installments_for_sale_in_lahore
    get "/plots-on-installments-in-lahore", SeoController, :plots_on_installments_in_lahore
    get "/3-years-installment", SeoController, :three_years_installment
    get "/plot-for-sale-in-batapur", SeoController, :plot_for_sale_in_batapur
    get "/plots-for-sale-near-bata-factory", SeoController, :plots_for_sale_near_bata_factory
    get "/plot-for-sale-near-bismillah-housing-society", SeoController, :plot_for_sale_near_bismillah_housing_society
    get "/plots-for-sale-lahore", SeoController, :plots_for_sale_lahore
    get "/buy-plot-in-lahore", SeoController, :buy_plot_in_lahore
    get "/plots-lahore", SeoController, :plots_lahore
    get "/5-marla-plot-for-sale-in-lahore", SeoController, :five_marla_plot_for_sale_in_lahore
    get "/10-marla-plot-for-sale-in-lahore", SeoController, :ten_marla_plot_for_sale_in_lahore
    get "/3-marla-plot-for-sale-in-lahore", SeoController, :three_marla_plot_for_sale_in_lahore

    # SEO-optimized keyword pages - Houses
    get "/house-for-sale-in-lahore", SeoController, :house_for_sale_in_lahore
    get "/houses-for-sale-in-lahore", SeoController, :houses_for_sale_in_lahore
    get "/cheap-house-for-sale-in-lahore", SeoController, :cheap_house_for_sale_in_lahore
    get "/affordable-houses-for-sale-in-lahore", SeoController, :affordable_houses_for_sale_in_lahore
    get "/residential-houses-for-sale-in-lahore", SeoController, :residential_houses_for_sale_in_lahore
    get "/house-on-installments-in-lahore", SeoController, :house_on_installments_in_lahore
    get "/houses-on-installments-in-lahore", SeoController, :houses_on_installments_in_lahore
    get "/buy-house-in-lahore", SeoController, :buy_house_in_lahore
    get "/houses-lahore", SeoController, :houses_lahore
  end

  # Other scopes may use custom stacks.
  # scope "/api", SafaEnclaveWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:safa_enclave, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: SafaEnclaveWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
