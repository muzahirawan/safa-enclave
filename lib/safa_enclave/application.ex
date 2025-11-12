defmodule SafaEnclave.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SafaEnclaveWeb.Telemetry,
      SafaEnclave.Repo,
      {DNSCluster, query: Application.get_env(:safa_enclave, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SafaEnclave.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: SafaEnclave.Finch},
      # Start a worker by calling: SafaEnclave.Worker.start_link(arg)
      # {SafaEnclave.Worker, arg},
      # Start to serve requests, typically the last entry
      SafaEnclaveWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SafaEnclave.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SafaEnclaveWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
