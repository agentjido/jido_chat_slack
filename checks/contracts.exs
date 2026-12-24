defmodule Jido.Chat.Slack.Plumbline.Contracts do
  @moduledoc false
  @behaviour Plumbline.Plugin
  alias Plumbline.{Check, Command}

  # Keeps the Covenant obligations behind `mix test.contracts` a required check.
  @impl true
  def check, do: Check.new!(:required, "contracts", equals: 0)

  @impl true
  def command, do: Command.mix(~w(covenant.check))
end
