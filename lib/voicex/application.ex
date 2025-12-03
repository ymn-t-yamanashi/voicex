defmodule Voicex.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      VoicexWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:voicex, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Voicex.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Voicex.Finch},
      # Start a worker by calling: Voicex.Worker.start_link(arg)
      # {Voicex.Worker, arg},
      # Start to serve requests, typically the last entry
      VoicexWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Voicex.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    VoicexWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
