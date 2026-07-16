defmodule PengeluaranApp.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      PengeluaranAppWeb.Telemetry,
      PengeluaranApp.Repo,
      {DNSCluster, query: Application.get_env(:pengeluaran_app, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: PengeluaranApp.PubSub},
      # Start a worker by calling: PengeluaranApp.Worker.start_link(arg)
      # {PengeluaranApp.Worker, arg},
      # Start to serve requests, typically the last entry
      PengeluaranAppWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: PengeluaranApp.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    PengeluaranAppWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
