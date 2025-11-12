# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     SafaEnclave.Repo.insert!(%SafaEnclave.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias SafaEnclave.Housing
alias SafaEnclave.Repo

# Clear existing data
Repo.delete_all(SafaEnclave.Housing.Plot)
Repo.delete_all(SafaEnclave.Housing.House)

IO.puts("Creating plots...")

# Plots data - Different sizes, prices, locations, and plot numbers
plot_data = [
  # Block A - Residential Plots
  %{
    title: "Plot A-101 - 2 Marla",
    slug: "plot-a-101-2-marla",
    description: "Premium 2 marla residential plot in Block A. Ideal for small families. Corner plot with park facing. All amenities included.",
    price_pkr: 900_000,
    size_marla: 2.0,
    location: "Safa Enclave Block A, Plot No. A-101"
  },
  %{
    title: "Plot A-205 - 3 Marla",
    slug: "plot-a-205-3-marla",
    description: "Spacious 3 marla residential plot in Block A. Main road facing with excellent connectivity. Perfect for medium-sized families.",
    price_pkr: 1_350_000,
    size_marla: 3.0,
    location: "Safa Enclave Block A, Plot No. A-205"
  },
  %{
    title: "Plot A-310 - 4 Marla",
    slug: "plot-a-310-4-marla",
    description: "Premium 4 marla corner plot in Block A. Prime location with park view. Ideal for comfortable family living.",
    price_pkr: 1_800_000,
    size_marla: 4.0,
    location: "Safa Enclave Block A, Plot No. A-310"
  },
  %{
    title: "Plot A-425 - 5 Marla",
    slug: "plot-a-425-5-marla",
    description: "Luxury 5 marla residential plot in Block A. Corner plot with main road access. Perfect for large families.",
    price_pkr: 2_250_000,
    size_marla: 5.0,
    location: "Safa Enclave Block A, Plot No. A-425"
  },
  %{
    title: "Plot A-501 - 6 Marla",
    slug: "plot-a-501-6-marla",
    description: "Premium 6 marla plot in Block A. Park facing with excellent ventilation. Ideal for spacious family homes.",
    price_pkr: 2_700_000,
    size_marla: 6.0,
    location: "Safa Enclave Block A, Plot No. A-501"
  },
  %{
    title: "Plot A-612 - 7 Marla",
    slug: "plot-a-612-7-marla",
    description: "Spacious 7 marla residential plot in Block A. Main road corner plot with premium location benefits.",
    price_pkr: 3_150_000,
    size_marla: 7.0,
    location: "Safa Enclave Block A, Plot No. A-612"
  },
  %{
    title: "Plot A-720 - 8 Marla",
    slug: "plot-a-720-8-marla",
    description: "Luxury 8 marla plot in Block A. Corner plot with park and main road access. Perfect for luxury homes.",
    price_pkr: 3_600_000,
    size_marla: 8.0,
    location: "Safa Enclave Block A, Plot No. A-720"
  },
  %{
    title: "Plot A-815 - 9 Marla",
    slug: "plot-a-815-9-marla",
    description: "Premium 9 marla residential plot in Block A. Ideal for large families and luxury construction.",
    price_pkr: 4_050_000,
    size_marla: 9.0,
    location: "Safa Enclave Block A, Plot No. A-815"
  },
  %{
    title: "Plot A-920 - 10 Marla",
    slug: "plot-a-920-10-marla",
    description: "Ultra-premium 10 marla corner plot in Block A. Main road and park facing. Perfect for luxury villas.",
    price_pkr: 4_500_000,
    size_marla: 10.0,
    location: "Safa Enclave Block A, Plot No. A-920"
  },
  # Block B - Residential Plots
  %{
    title: "Plot B-102 - 2 Marla",
    slug: "plot-b-102-2-marla",
    description: "Affordable 2 marla plot in Block B. Close to Al Qaim Arabian Stud Farm. Great investment opportunity.",
    price_pkr: 900_000,
    size_marla: 2.0,
    location: "Safa Enclave Block B, Plot No. B-102"
  },
  %{
    title: "Plot B-218 - 3 Marla",
    slug: "plot-b-218-3-marla",
    description: "Premium 3 marla plot in Block B. Park facing location with excellent connectivity. Ideal for families.",
    price_pkr: 1_350_000,
    size_marla: 3.0,
    location: "Safa Enclave Block B, Plot No. B-218"
  },
  %{
    title: "Plot B-325 - 4 Marla",
    slug: "plot-b-325-4-marla",
    description: "Spacious 4 marla corner plot in Block B. Main road access with premium location benefits.",
    price_pkr: 1_800_000,
    size_marla: 4.0,
    location: "Safa Enclave Block B, Plot No. B-325"
  },
  %{
    title: "Plot B-435 - 5 Marla",
    slug: "plot-b-435-5-marla",
    description: "Luxury 5 marla plot in Block B. Just 10 meters from Al Qaim Arabian Stud Farm. Premium location.",
    price_pkr: 2_250_000,
    size_marla: 5.0,
    location: "Safa Enclave Block B, Plot No. B-435"
  },
  %{
    title: "Plot B-548 - 6 Marla",
    slug: "plot-b-548-6-marla",
    description: "Premium 6 marla corner plot in Block B. Park facing with excellent ventilation and natural light.",
    price_pkr: 2_700_000,
    size_marla: 6.0,
    location: "Safa Enclave Block B, Plot No. B-548"
  },
  %{
    title: "Plot B-656 - 7 Marla",
    slug: "plot-b-656-7-marla",
    description: "Spacious 7 marla residential plot in Block B. Main road facing corner plot. Perfect for luxury homes.",
    price_pkr: 3_150_000,
    size_marla: 7.0,
    location: "Safa Enclave Block B, Plot No. B-656"
  },
  %{
    title: "Plot B-765 - 8 Marla",
    slug: "plot-b-765-8-marla",
    description: "Luxury 8 marla plot in Block B. Corner plot with dual road access. Ideal for large family homes.",
    price_pkr: 3_600_000,
    size_marla: 8.0,
    location: "Safa Enclave Block B, Plot No. B-765"
  },
  %{
    title: "Plot B-872 - 9 Marla",
    slug: "plot-b-872-9-marla",
    description: "Premium 9 marla residential plot in Block B. Park and main road facing. Perfect for luxury construction.",
    price_pkr: 4_050_000,
    size_marla: 9.0,
    location: "Safa Enclave Block B, Plot No. B-872"
  },
  %{
    title: "Plot B-985 - 10 Marla",
    slug: "plot-b-985-10-marla",
    description: "Ultra-premium 10 marla corner plot in Block B. Close to Al Qaim Arabian Stud Farm. Best location in the society.",
    price_pkr: 4_500_000,
    size_marla: 10.0,
    location: "Safa Enclave Block B, Plot No. B-985"
  },
  # Commercial Plots
  %{
    title: "Commercial Plot C-101 - 4 Marla",
    slug: "commercial-plot-c-101-4-marla",
    description: "Prime commercial plot in Commercial Block C. Main road facing, ideal for shops and offices. High foot traffic area.",
    price_pkr: 2_400_000,
    size_marla: 4.0,
    location: "Safa Enclave Commercial Block C, Plot No. C-101"
  },
  %{
    title: "Commercial Plot C-205 - 5 Marla",
    slug: "commercial-plot-c-205-5-marla",
    description: "Premium commercial corner plot in Block C. Main road facing with excellent visibility. Perfect for retail business.",
    price_pkr: 3_000_000,
    size_marla: 5.0,
    location: "Safa Enclave Commercial Block C, Plot No. C-205"
  },
  %{
    title: "Commercial Plot C-310 - 6 Marla",
    slug: "commercial-plot-c-310-6-marla",
    description: "Large commercial plot in Block C. Ideal for showrooms and large retail outlets. Prime commercial location.",
    price_pkr: 3_600_000,
    size_marla: 6.0,
    location: "Safa Enclave Commercial Block C, Plot No. C-310"
  },
  # Semi-Commercial Plots
  %{
    title: "Semi-Commercial Plot SC-101 - 4 Marla",
    slug: "semi-commercial-plot-sc-101-4-marla",
    description: "Versatile semi-commercial plot. Can be used for both residential and commercial purposes. Great investment opportunity.",
    price_pkr: 2_100_000,
    size_marla: 4.0,
    location: "Safa Enclave Semi-Commercial Block, Plot No. SC-101"
  },
  %{
    title: "Semi-Commercial Plot SC-202 - 5 Marla",
    slug: "semi-commercial-plot-sc-202-5-marla",
    description: "Premium semi-commercial corner plot. Main road facing with dual usage flexibility. Perfect for home office setup.",
    price_pkr: 2_625_000,
    size_marla: 5.0,
    location: "Safa Enclave Semi-Commercial Block, Plot No. SC-202"
  }
]

# Create plots
for plot <- plot_data do
  case Housing.create_plot(plot) do
    {:ok, _plot} -> IO.puts("  ✓ Created: #{plot.title}")
    {:error, changeset} -> IO.puts("  ✗ Error creating #{plot.title}: #{inspect(changeset.errors)}")
  end
end

IO.puts("\nCreating houses...")

# Houses data - Different configurations, prices, and locations
house_data = [
  %{
    title: "House H-101 - 2 Bedroom",
    slug: "house-h-101-2-bedroom",
    description: "Beautiful 2 bedroom house in Block A. Modern design with all amenities. Perfect for small families. Ready to move in.",
    price_pkr: 3_500_000,
    bedrooms: 2,
    bathrooms: 2,
    area_sqft: 1200,
    location: "Safa Enclave Block A, House No. H-101"
  },
  %{
    title: "House H-205 - 3 Bedroom",
    slug: "house-h-205-3-bedroom",
    description: "Spacious 3 bedroom house in Block A. Corner house with park view. Fully furnished with modern amenities. Ideal for medium families.",
    price_pkr: 4_500_000,
    bedrooms: 3,
    bathrooms: 3,
    area_sqft: 1800,
    location: "Safa Enclave Block A, House No. H-205"
  },
  %{
    title: "House H-310 - 4 Bedroom",
    slug: "house-h-310-4-bedroom",
    description: "Luxury 4 bedroom house in Block A. Main road facing with premium location. Large living spaces and modern design. Perfect for large families.",
    price_pkr: 6_000_000,
    bedrooms: 4,
    bathrooms: 4,
    area_sqft: 2400,
    location: "Safa Enclave Block A, House No. H-310"
  },
  %{
    title: "House H-425 - 5 Bedroom",
    slug: "house-h-425-5-bedroom",
    description: "Ultra-premium 5 bedroom house in Block A. Corner house with dual road access. Luxury finishes and spacious layout. Perfect for extended families.",
    price_pkr: 8_000_000,
    bedrooms: 5,
    bathrooms: 5,
    area_sqft: 3000,
    location: "Safa Enclave Block A, House No. H-425"
  },
  %{
    title: "House H-502 - 2 Bedroom",
    slug: "house-h-502-2-bedroom",
    description: "Modern 2 bedroom house in Block B. Close to Al Qaim Arabian Stud Farm. Clean design with all modern amenities. Great investment property.",
    price_pkr: 3_200_000,
    bedrooms: 2,
    bathrooms: 2,
    area_sqft: 1150,
    location: "Safa Enclave Block B, House No. H-502"
  },
  %{
    title: "House H-618 - 3 Bedroom",
    slug: "house-h-618-3-bedroom",
    description: "Beautiful 3 bedroom house in Block B. Park facing location with excellent ventilation. Modern amenities included. Ready for immediate occupancy.",
    price_pkr: 4_200_000,
    bedrooms: 3,
    bathrooms: 3,
    area_sqft: 1750,
    location: "Safa Enclave Block B, House No. H-618"
  },
  %{
    title: "House H-725 - 4 Bedroom",
    slug: "house-h-725-4-bedroom",
    description: "Luxury 4 bedroom corner house in Block B. Just 10 meters from Al Qaim Arabian Stud Farm. Premium location with modern architecture.",
    price_pkr: 5_800_000,
    bedrooms: 4,
    bathrooms: 4,
    area_sqft: 2300,
    location: "Safa Enclave Block B, House No. H-725"
  },
  %{
    title: "House H-832 - 5 Bedroom",
    slug: "house-h-832-5-bedroom",
    description: "Ultra-luxury 5 bedroom house in Block B. Premium location near Al Qaim Arabian Stud Farm. Spacious design with luxury finishes. Perfect for large families.",
    price_pkr: 7_500_000,
    bedrooms: 5,
    bathrooms: 5,
    area_sqft: 3200,
    location: "Safa Enclave Block B, House No. H-832"
  },
  %{
    title: "House H-915 - 3 Bedroom Duplex",
    slug: "house-h-915-3-bedroom-duplex",
    description: "Modern 3 bedroom duplex house in Block A. Two-story design with separate living areas. Perfect for multi-generational families.",
    price_pkr: 5_500_000,
    bedrooms: 3,
    bathrooms: 3,
    area_sqft: 2000,
    location: "Safa Enclave Block A, House No. H-915"
  },
  %{
    title: "House H-1024 - 4 Bedroom Duplex",
    slug: "house-h-1024-4-bedroom-duplex",
    description: "Luxury 4 bedroom duplex house in Block B. Corner location with premium design. Large living spaces and modern amenities. Perfect for luxury living.",
    price_pkr: 7_000_000,
    bedrooms: 4,
    bathrooms: 4,
    area_sqft: 2800,
    location: "Safa Enclave Block B, House No. H-1024"
  }
]

# Create houses
for house <- house_data do
  case Housing.create_house(house) do
    {:ok, _house} -> IO.puts("  ✓ Created: #{house.title}")
    {:error, changeset} -> IO.puts("  ✗ Error creating #{house.title}: #{inspect(changeset.errors)}")
  end
end

IO.puts("\n✓ Seeding completed!")
IO.puts("  Created #{length(plot_data)} plots")
IO.puts("  Created #{length(house_data)} houses")
