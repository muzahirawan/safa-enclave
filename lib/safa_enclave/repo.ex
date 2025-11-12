defmodule SafaEnclave.Repo do
  use Ecto.Repo,
    otp_app: :safa_enclave,
    adapter: Ecto.Adapters.Postgres
end
