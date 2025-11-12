defmodule SafaEnclaveWeb.SeoController do
  use SafaEnclaveWeb, :controller

  alias SafaEnclave.Housing

  defp base_url do
    "https://safaenclave.com"
  end

  defp absolute_url(path) do
    base_url() <> path
  end

  defp build_schema_json(type, title, description, url) do
    Jason.encode!(%{
      "@context" => "https://schema.org",
      "@type" => type,
      "name" => title,
      "description" => description,
      "url" => url,
      "address" => %{
        "@type" => "PostalAddress",
        "streetAddress" => "Main Bhaseen Road, Near Bhaseen Bridge",
        "addressLocality" => "Batapur",
        "addressRegion" => "Lahore",
        "addressCountry" => "PK"
      },
      "geo" => %{
        "@type" => "GeoCoordinates",
        "latitude" => 31.5497,
        "longitude" => 74.3436
      }
    })
  end

  def plot_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plot-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Plot for Sale in Lahore | Affordable Residential Plots | Safa Enclave",
      meta_description: "Find the best plots for sale in Lahore at Safa Enclave. Affordable residential plots with flexible payment plans. 2-10 marla plots available. Starting from PKR 900,000. Book now!",
      meta_keywords: "plot for sale in lahore, plots for sale in lahore, residential plots lahore, plots lahore, safa enclave lahore, affordable plots lahore, cheap plots lahore, plot lahore, buy plot in lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plot for Sale in Lahore", "Affordable residential plots for sale in Lahore", url)
    )
  end

  def plots_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plots-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Plots for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Plots for sale in Lahore at Safa Enclave. Best prices guaranteed! 2-10 marla residential plots available. Flexible 3-year installment plans. Starting from PKR 900,000.",
      meta_keywords: "plots for sale in lahore, plot for sale in lahore, residential plots lahore, plots lahore, affordable plots lahore, cheap plots lahore, buy plots lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plots for Sale in Lahore", "Plots for sale in Lahore at best prices", url)
    )
  end

  def cheap_plot_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/cheap-plot-for-sale-in-lahore")

    render(conn, :cheap_plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Cheap Plot for Sale in Lahore | Lowest Rates | Safa Enclave",
      meta_description: "Cheap plots for sale in Lahore at Safa Enclave. Lowest rates guaranteed! Affordable residential plots starting from PKR 900,000. Flexible 3-year installment plans available. Book today!",
      meta_keywords: "cheap plot for sale in lahore, cheap plots lahore, affordable plots lahore, low cost plots lahore, budget plots lahore, cheapest plots lahore, plot for sale cheap lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Cheap Plot for Sale in Lahore", "Cheap plots for sale in Lahore at lowest rates", url)
    )
  end

  def affordable_plots_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/affordable-plots-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Affordable Plots for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Affordable plots for sale in Lahore at Safa Enclave. Best prices guaranteed! 2-10 marla residential plots available. Flexible payment plans. Starting from PKR 900,000.",
      meta_keywords: "affordable plots for sale in lahore, affordable plots lahore, cheap plots lahore, budget plots lahore, low cost plots lahore, plots lahore affordable",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Affordable Plots for Sale in Lahore", "Affordable plots for sale in Lahore", url)
    )
  end

  def residential_plots_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/residential-plots-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Residential Plots for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Residential plots for sale in Lahore at Safa Enclave. 2-10 marla plots available. Best prices guaranteed! Flexible 3-year installment plans. Starting from PKR 900,000.",
      meta_keywords: "residential plots for sale in lahore, residential plots lahore, plots lahore residential, residential plot lahore, plots for sale lahore residential",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Residential Plots for Sale in Lahore", "Residential plots for sale in Lahore", url)
    )
  end

  def plot_on_installments(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plot-on-installments")

    render(conn, :plot_on_installments,
      plots: plots,
      page_title: "Plot on Installments | Easy Payment Plans | Safa Enclave",
      meta_description: "Buy plots on installments at Safa Enclave. Easy 3-year installment plans available. No hidden charges. Flexible payment options for residential plots. Book now!",
      meta_keywords: "plot on installments, plots on installments, installment plots, easy installments plots, flexible payment plots, plot installment plan, plot monthly payment",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plot on Installments", "Buy plots on installments with easy payment plans", url)
    )
  end

  def plot_on_installments_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plot-on-installments-for-sale-in-lahore")

    render(conn, :plot_on_installments_for_sale_in_lahore,
      plots: plots,
      page_title: "Plot on Installments for Sale in Lahore | 3-Year Plans | Safa Enclave",
      meta_description: "Plots on installments for sale in Lahore. Safa Enclave offers flexible 3-year installment plans. Affordable residential plots starting from PKR 900,000. Easy payment options.",
      meta_keywords: "plot on installments for sale in lahore, installment plots lahore, plots on installments lahore, easy installments lahore, plot installment lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plot on Installments for Sale in Lahore", "Plots on installments for sale in Lahore", url)
    )
  end

  def plots_on_installments_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plots-on-installments-in-lahore")

    render(conn, :plot_on_installments_for_sale_in_lahore,
      plots: plots,
      page_title: "Plots on Installments in Lahore | Easy Payment Plans | Safa Enclave",
      meta_description: "Plots on installments in Lahore at Safa Enclave. Flexible 3-year installment plans. No interest charges. 2-10 marla plots available. Starting from PKR 900,000.",
      meta_keywords: "plots on installments in lahore, plot on installments lahore, installment plots lahore, plots installment lahore, easy installments lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plots on Installments in Lahore", "Plots on installments in Lahore", url)
    )
  end

  def three_years_installment(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/3-years-installment")

    render(conn, :three_years_installment,
      plots: plots,
      page_title: "3 Years Installment Plan | Easy Payment Plans | Safa Enclave",
      meta_description: "Buy plots with 3 years installment plan at Safa Enclave. Easy monthly payments. No interest charges. Flexible payment options for residential plots in Lahore. Book now!",
      meta_keywords: "3 years installment, 3 year installment plan, 3 years easy installment, plot installment 3 years, 3 year payment plan, 3 year installment lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "3 Years Installment Plan", "Buy plots with 3 years installment plan", url)
    )
  end

  def plot_for_sale_in_batapur(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plot-for-sale-in-batapur")

    render(conn, :plot_for_sale_in_batapur,
      plots: plots,
      page_title: "Plot for Sale in Batapur | Affordable Plots | Safa Enclave",
      meta_description: "Find plots for sale in Batapur, Lahore at Safa Enclave. Affordable residential plots near Batapur. 2-10 marla plots available with flexible payment plans. Best prices!",
      meta_keywords: "plot for sale in batapur, plots batapur lahore, batapur plots, residential plots batapur, affordable plots batapur, plots for sale batapur",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plot for Sale in Batapur", "Plots for sale in Batapur Lahore", url)
    )
  end

  def plots_for_sale_near_bata_factory(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plots-for-sale-near-bata-factory")

    render(conn, :plots_for_sale_near_bata_factory,
      plots: plots,
      page_title: "Plots for Sale Near Bata Factory | Safa Enclave",
      meta_description: "Plots for sale near Bata Factory in Lahore. Safa Enclave offers premium residential plots close to Bata Factory. 2-10 marla plots with flexible installment plans. Book today!",
      meta_keywords: "plots for sale near bata factory, plots near bata factory, bata factory plots, residential plots near bata factory, plots bata factory lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plots for Sale Near Bata Factory", "Plots for sale near Bata Factory Lahore", url)
    )
  end

  def plot_for_sale_near_bismillah_housing_society(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plot-for-sale-near-bismillah-housing-society")

    render(conn, :plot_for_sale_near_bismillah_housing_society,
      plots: plots,
      page_title: "Plot for Sale Near Bismillah Housing Society | Safa Enclave",
      meta_description: "Plots for sale near Bismillah Housing Society in Lahore. Safa Enclave offers affordable residential plots close to Bismillah Housing Society. Flexible payment plans available.",
      meta_keywords: "plot for sale near bismillah housing society, plots near bismillah housing society, bismillah housing society plots, residential plots near bismillah",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plot for Sale Near Bismillah Housing Society", "Plots for sale near Bismillah Housing Society", url)
    )
  end

  def plots_for_sale_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plots-for-sale-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Plots for Sale Lahore | Best Prices | Safa Enclave",
      meta_description: "Plots for sale Lahore at Safa Enclave. Best prices guaranteed! 2-10 marla residential plots available. Flexible 3-year installment plans. Starting from PKR 900,000.",
      meta_keywords: "plots for sale lahore, plot for sale lahore, plots lahore, residential plots lahore, affordable plots lahore, cheap plots lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plots for Sale Lahore", "Plots for sale Lahore", url)
    )
  end

  def buy_plot_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/buy-plot-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Buy Plot in Lahore | Best Prices | Safa Enclave",
      meta_description: "Buy plot in Lahore at Safa Enclave. Best prices guaranteed! 2-10 marla residential plots available. Flexible 3-year installment plans. Starting from PKR 900,000. Book now!",
      meta_keywords: "buy plot in lahore, buy plots lahore, plot for sale lahore, plots lahore, residential plots lahore, affordable plots lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Buy Plot in Lahore", "Buy plot in Lahore at best prices", url)
    )
  end

  def plots_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/plots-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "Plots Lahore | Best Prices | Safa Enclave",
      meta_description: "Plots Lahore at Safa Enclave. Best prices guaranteed! 2-10 marla residential plots available. Flexible 3-year installment plans. Starting from PKR 900,000.",
      meta_keywords: "plots lahore, plot lahore, residential plots lahore, affordable plots lahore, cheap plots lahore, plots for sale lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Plots Lahore", "Plots Lahore at best prices", url)
    )
  end

  def five_marla_plot_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/5-marla-plot-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "5 Marla Plot for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "5 marla plot for sale in Lahore at Safa Enclave. Best prices guaranteed! Flexible 3-year installment plans available. Book your 5 marla plot today!",
      meta_keywords: "5 marla plot for sale in lahore, 5 marla plot lahore, 5 marla plots lahore, 5 marla residential plot lahore, buy 5 marla plot lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "5 Marla Plot for Sale in Lahore", "5 marla plot for sale in Lahore", url)
    )
  end

  def ten_marla_plot_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/10-marla-plot-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "10 Marla Plot for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "10 marla plot for sale in Lahore at Safa Enclave. Best prices guaranteed! Flexible 3-year installment plans available. Book your 10 marla plot today!",
      meta_keywords: "10 marla plot for sale in lahore, 10 marla plot lahore, 10 marla plots lahore, 10 marla residential plot lahore, buy 10 marla plot lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "10 Marla Plot for Sale in Lahore", "10 marla plot for sale in Lahore", url)
    )
  end

  def three_marla_plot_for_sale_in_lahore(conn, _params) do
    plots = Housing.list_plots()
    url = absolute_url("/3-marla-plot-for-sale-in-lahore")

    render(conn, :plot_for_sale_in_lahore,
      plots: plots,
      page_title: "3 Marla Plot for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "3 marla plot for sale in Lahore at Safa Enclave. Best prices guaranteed! Flexible 3-year installment plans available. Book your 3 marla plot today!",
      meta_keywords: "3 marla plot for sale in lahore, 3 marla plot lahore, 3 marla plots lahore, 3 marla residential plot lahore, buy 3 marla plot lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "3 Marla Plot for Sale in Lahore", "3 marla plot for sale in Lahore", url)
    )
  end

  # House-related SEO pages
  def house_for_sale_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/house-for-sale-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "House for Sale in Lahore | Affordable Houses | Safa Enclave",
      meta_description: "Find the best house for sale in Lahore at Safa Enclave. Affordable residential houses with flexible payment plans. Modern houses available. Best prices guaranteed!",
      meta_keywords: "house for sale in lahore, houses for sale in lahore, residential houses lahore, houses lahore, safa enclave lahore, affordable houses lahore, cheap houses lahore, house lahore, buy house in lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "House for Sale in Lahore", "Affordable houses for sale in Lahore", url)
    )
  end

  def houses_for_sale_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/houses-for-sale-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Houses for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Houses for sale in Lahore at Safa Enclave. Best prices guaranteed! Modern residential houses available. Flexible payment plans. Book your dream house today!",
      meta_keywords: "houses for sale in lahore, house for sale in lahore, residential houses lahore, houses lahore, affordable houses lahore, cheap houses lahore, buy houses lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Houses for Sale in Lahore", "Houses for sale in Lahore at best prices", url)
    )
  end

  def cheap_house_for_sale_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/cheap-house-for-sale-in-lahore")

    render(conn, :cheap_house_for_sale_in_lahore,
      houses: houses,
      page_title: "Cheap House for Sale in Lahore | Lowest Rates | Safa Enclave",
      meta_description: "Cheap houses for sale in Lahore at Safa Enclave. Lowest rates guaranteed! Affordable residential houses available. Flexible payment plans. Book today!",
      meta_keywords: "cheap house for sale in lahore, cheap houses lahore, affordable houses lahore, low cost houses lahore, budget houses lahore, cheapest houses lahore, house for sale cheap lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Cheap House for Sale in Lahore", "Cheap houses for sale in Lahore at lowest rates", url)
    )
  end

  def affordable_houses_for_sale_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/affordable-houses-for-sale-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Affordable Houses for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Affordable houses for sale in Lahore at Safa Enclave. Best prices guaranteed! Modern residential houses available. Flexible payment plans. Book now!",
      meta_keywords: "affordable houses for sale in lahore, affordable houses lahore, cheap houses lahore, budget houses lahore, low cost houses lahore, houses lahore affordable",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Affordable Houses for Sale in Lahore", "Affordable houses for sale in Lahore", url)
    )
  end

  def residential_houses_for_sale_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/residential-houses-for-sale-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Residential Houses for Sale in Lahore | Best Prices | Safa Enclave",
      meta_description: "Residential houses for sale in Lahore at Safa Enclave. Modern houses available. Best prices guaranteed! Flexible payment plans. Book your dream house today!",
      meta_keywords: "residential houses for sale in lahore, residential houses lahore, houses lahore residential, residential house lahore, houses for sale lahore residential",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Residential Houses for Sale in Lahore", "Residential houses for sale in Lahore", url)
    )
  end

  def house_on_installments_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/house-on-installments-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "House on Installments in Lahore | Easy Payment Plans | Safa Enclave",
      meta_description: "Buy house on installments in Lahore at Safa Enclave. Flexible 3-year installment plans available. No hidden charges. Easy payment options. Book now!",
      meta_keywords: "house on installments in lahore, houses on installments lahore, house installment lahore, easy installments house lahore, house monthly payment lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "House on Installments in Lahore", "Buy house on installments in Lahore", url)
    )
  end

  def houses_on_installments_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/houses-on-installments-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Houses on Installments in Lahore | Easy Payment Plans | Safa Enclave",
      meta_description: "Houses on installments in Lahore at Safa Enclave. Flexible 3-year installment plans. No interest charges. Modern houses available. Book your dream house today!",
      meta_keywords: "houses on installments in lahore, house on installments lahore, houses installment lahore, easy installments houses lahore, houses monthly payment lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Houses on Installments in Lahore", "Houses on installments in Lahore", url)
    )
  end

  def buy_house_in_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/buy-house-in-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Buy House in Lahore | Best Prices | Safa Enclave",
      meta_description: "Buy house in Lahore at Safa Enclave. Best prices guaranteed! Modern residential houses available. Flexible payment plans. Book your dream house today!",
      meta_keywords: "buy house in lahore, buy houses lahore, house for sale lahore, houses lahore, residential houses lahore, affordable houses lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Buy House in Lahore", "Buy house in Lahore at best prices", url)
    )
  end

  def houses_lahore(conn, _params) do
    houses = Housing.list_houses()
    url = absolute_url("/houses-lahore")

    render(conn, :house_for_sale_in_lahore,
      houses: houses,
      page_title: "Houses Lahore | Best Prices | Safa Enclave",
      meta_description: "Houses Lahore at Safa Enclave. Best prices guaranteed! Modern residential houses available. Flexible payment plans. Book your dream house today!",
      meta_keywords: "houses lahore, house lahore, residential houses lahore, affordable houses lahore, cheap houses lahore, houses for sale lahore",
      canonical_url: url,
      schema_json: build_schema_json("RealEstateAgent", "Houses Lahore", "Houses Lahore at best prices", url)
    )
  end
end
