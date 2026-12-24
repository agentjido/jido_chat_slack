# Plumbline requires Elixir 1.20. Older test lanes do not load it, so these
# contracts compile to nothing there and run only where Plumbline is available.
unless Code.ensure_loaded?(Plumbline.APICase) do
  defmodule Plumbline.APICase do
    @moduledoc false
    defmacro __using__(_opts), do: quote(do: import(Plumbline.APICase))
    defmacro public_api(_module, _block), do: nil
    defmacro internal(_module), do: nil
  end
end

defmodule Jido.Chat.Slack.PublicAPIContractTest do
  use Plumbline.APICase, async: true

  public_api Jido.Chat.Slack do
    @spec actions() :: [module()]
    @spec adapter() :: module()
    @spec event_definitions() :: [module()]
    @spec operations() :: [{module(), module()}]
    @spec signal_definitions() :: [module()]
  end

  public_api Jido.Chat.Slack.Adapter do
  end

  public_api Jido.Chat.Slack.DeleteOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct base_url: :optional, req: :optional, token: :optional, transport: :optional
    @type t() :: %Jido.Chat.Slack.DeleteOptions{
            base_url: binary() | nil | nil,
            req: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.EditOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec payload_opts(t()) :: map()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct attachments: :optional,
            base_url: :optional,
            blocks: :optional,
            mrkdwn: :optional,
            req: :optional,
            token: :optional,
            transport: :optional
    @type t() :: %Jido.Chat.Slack.EditOptions{
            attachments: any() | nil | nil,
            base_url: binary() | nil | nil,
            blocks: any() | nil | nil,
            mrkdwn: boolean() | nil | nil,
            req: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.EphemeralOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec payload_opts(t()) :: map()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct attachments: :optional,
            base_url: :optional,
            blocks: :optional,
            mrkdwn: :optional,
            req: :optional,
            thread_ts: :optional,
            token: :optional,
            transport: :optional
    @type t() :: %Jido.Chat.Slack.EphemeralOptions{
            attachments: any() | nil | nil,
            base_url: binary() | nil | nil,
            blocks: any() | nil | nil,
            mrkdwn: boolean() | nil | nil,
            req: any() | nil | nil,
            thread_ts: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.FetchOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct base_url: :optional,
            cursor: :optional,
            direction: :optional,
            inclusive: :optional,
            limit: :optional,
            req: :optional,
            thread_ts: :optional,
            token: :optional,
            transport: :optional
    @type t() :: %Jido.Chat.Slack.FetchOptions{
            base_url: binary() | nil | nil,
            cursor: binary() | nil | nil,
            direction: :backward | :forward,
            inclusive: boolean() | nil | nil,
            limit: integer(),
            req: any() | nil | nil,
            thread_ts: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.InteractionResponse do
    @function socket_ack_payload: 2
    @function webhook_response: 1
    @spec socket_ack_payload(map(), term(), keyword()) :: map()
    @spec webhook_response(term(), keyword()) :: map() | nil
  end

  public_api Jido.Chat.Slack.MetadataOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct base_url: :optional,
            include_num_members: :optional,
            req: :optional,
            token: :optional,
            transport: :optional
    @type t() :: %Jido.Chat.Slack.MetadataOptions{
            base_url: binary() | nil | nil,
            include_num_members: boolean(),
            req: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.ModalOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct base_url: :optional,
            req: :optional,
            token: :optional,
            transport: :optional,
            trigger_id: :optional
    @type t() :: %Jido.Chat.Slack.ModalOptions{
            base_url: binary() | nil | nil,
            req: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any(),
            trigger_id: binary() | nil | nil
          }
  end

  public_api Jido.Chat.Slack.Normalizer do
  end

  public_api Jido.Chat.Slack.ReactionOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct base_url: :optional, req: :optional, token: :optional, transport: :optional
    @type t() :: %Jido.Chat.Slack.ReactionOptions{
            base_url: binary() | nil | nil,
            req: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any()
          }
  end

  public_api Jido.Chat.Slack.Renderer do
    @spec card(Jido.Chat.Card.t() | map()) :: {:error, term()} | {:ok, card_render()}
    @spec modal(Jido.Chat.Modal.t() | map()) :: {:error, term()} | {:ok, map()}
    @spec option_limit() :: pos_integer()
    @spec options_response(map()) :: {:error, term()} | {:ok, map()}
    @type card_render() :: %{blocks: [map()], text: String.t(), fallback_used: boolean()}
  end

  public_api Jido.Chat.Slack.SendCard do
    @function invoke: 3
    @function new!: 0
    @function new!: 1
    @function new: 0
    @function new: 1
    @function reply: 2
    @spec authoring_contract() :: map()
    @spec datacontenttype() :: String.t() | nil
    @spec dataschema() :: String.t() | nil
    @spec default_source() :: String.t() | nil
    @spec description() :: String.t() | nil
    @spec name() :: String.t()
    @spec new!(term(), keyword() | map()) :: Jido.Signal.t() | no_return()
    @spec new(term(), keyword() | map()) ::
            {:error, String.t() | [Zoi.Error.t()]} | {:ok, Jido.Signal.t()}
    @spec output_schema() :: Jido.Action.schema()
    @spec reply(Jido.Signal.t(), map(), keyword() | map()) ::
            {:error, term()} | {:ok, Jido.Signal.t()}
    @spec result_schema() :: Zoi.schema()
    @spec run(map(), map()) :: Jido.Action.result()
    @spec schema() :: Jido.Action.schema()
    @spec signal_definition() :: module()
    @spec signal_definitions() :: [module()]
    @spec type() :: String.t()
    @spec validate_data(term()) :: Zoi.result()
    @spec validate_output(Jido.Action.Output.t() | map()) ::
            {:error, Jido.Error.ValidationError.t()} | {:ok, Jido.Action.Output.t() | map()}
    @spec validate_params(term()) :: {:error, term()} | {:ok, map()}
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Chat.Slack.SendCard.Completed do
    @function new!: 0
    @function new!: 1
    @function new: 0
    @function new: 1
    @spec datacontenttype() :: String.t() | nil
    @spec dataschema() :: String.t() | nil
    @spec default_source() :: String.t() | nil
    @spec new!(term(), keyword() | map()) :: Jido.Signal.t() | no_return()
    @spec new(term(), keyword() | map()) ::
            {:error, String.t() | [Jido.Joi.error()]} | {:ok, Jido.Signal.t()}
    @spec schema() :: Jido.Joi.schema()
    @spec type() :: String.t()
    @spec validate_data(term()) :: Jido.Joi.result()
  end

  public_api Jido.Chat.Slack.SendCard.Failed do
    @function new!: 0
    @function new!: 1
    @function new: 0
    @function new: 1
    @spec datacontenttype() :: String.t() | nil
    @spec dataschema() :: String.t() | nil
    @spec default_source() :: String.t() | nil
    @spec new!(term(), keyword() | map()) :: Jido.Signal.t() | no_return()
    @spec new(term(), keyword() | map()) ::
            {:error, String.t() | [Jido.Joi.error()]} | {:ok, Jido.Signal.t()}
    @spec schema() :: Jido.Joi.schema()
    @spec type() :: String.t()
    @spec validate_data(term()) :: Jido.Joi.result()
  end

  public_api Jido.Chat.Slack.SendOptions do
    @spec new(keyword() | map() | t()) :: t()
    @spec payload_opts(t()) :: map()
    @spec schema() :: Zoi.schema()
    @spec transport_opts(t()) :: keyword()
    @struct attachments: :optional,
            base_url: :optional,
            blocks: :optional,
            icon_emoji: :optional,
            icon_url: :optional,
            mrkdwn: :optional,
            reply_broadcast: :optional,
            req: :optional,
            thread_ts: :optional,
            token: :optional,
            transport: :optional,
            unfurl_links: :optional,
            unfurl_media: :optional,
            username: :optional
    @type t() :: %Jido.Chat.Slack.SendOptions{
            attachments: any() | nil | nil,
            base_url: binary() | nil | nil,
            blocks: any() | nil | nil,
            icon_emoji: binary() | nil | nil,
            icon_url: binary() | nil | nil,
            mrkdwn: boolean() | nil | nil,
            reply_broadcast: boolean() | nil | nil,
            req: any() | nil | nil,
            thread_ts: any() | nil | nil,
            token: binary() | nil | nil,
            transport: any(),
            unfurl_links: boolean() | nil | nil,
            unfurl_media: boolean() | nil | nil,
            username: binary() | nil | nil
          }
  end

  public_api Jido.Chat.Slack.Signal.SendCard do
    @function new!: 0
    @function new!: 1
    @function new: 0
    @function new: 1
    @spec datacontenttype() :: String.t() | nil
    @spec dataschema() :: String.t() | nil
    @spec default_source() :: String.t() | nil
    @spec new!(term(), keyword() | map()) :: Jido.Signal.t() | no_return()
    @spec new(term(), keyword() | map()) ::
            {:error, String.t() | [Jido.Joi.error()]} | {:ok, Jido.Signal.t()}
    @spec schema() :: Jido.Joi.schema()
    @spec type() :: String.t()
    @spec validate_data(term()) :: Jido.Joi.result()
  end

  public_api Jido.Chat.Slack.SocketMode.Client do
    @callback open_socket(app_token :: String.t(), opts :: keyword()) ::
                {:error, term()} | {:ok, String.t()}
  end

  public_api Jido.Chat.Slack.SocketMode.ReqClient do
  end

  public_api Jido.Chat.Slack.SocketMode.SocketClient do
    @callback close(socket :: term()) :: :ok | {:error, term()}
    @callback connect(url :: String.t(), owner :: pid(), opts :: keyword()) ::
                {:error, term()} | {:ok, term()}
    @callback send_text(socket :: term(), payload :: String.t()) :: :ok | {:error, term()}
  end

  public_api Jido.Chat.Slack.SocketMode.WebSockexClient do
  end

  public_api Jido.Chat.Slack.Source do
  end

  public_api Jido.Chat.Slack.Transport do
    @callback add_reaction(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                emoji :: String.t(),
                opts :: keyword()
              ) :: api_result()
    @callback delete_message(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                opts :: keyword()
              ) :: api_result()
    @callback download_file(url :: String.t(), opts :: keyword()) ::
                {:error, term()} | {:ok, binary()}
    @callback edit_message(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                text :: String.t(),
                opts :: keyword()
              ) :: api_result()
    @callback fetch_channel_messages(channel_id :: String.t() | integer(), opts :: keyword()) ::
                api_result()
    @callback fetch_message(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                opts :: keyword()
              ) :: api_result()
    @callback fetch_messages(channel_id :: String.t() | integer(), opts :: keyword()) :: api_result()
    @callback fetch_metadata(channel_id :: String.t() | integer(), opts :: keyword()) :: api_result()
    @callback fetch_thread(channel_id :: String.t() | integer(), opts :: keyword()) :: api_result()
    @callback get_permalink(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                opts :: keyword()
              ) :: {:error, term()} | {:ok, String.t()}
    @callback get_user(user_id :: String.t() | integer(), opts :: keyword()) :: api_result()
    @callback list_threads(channel_id :: String.t() | integer(), opts :: keyword()) :: api_result()
    @callback mark_as_read(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                opts :: keyword()
              ) :: api_result()
    @callback open_dm(user_id :: String.t() | integer(), opts :: keyword()) ::
                {:error, term()} | {:ok, String.t() | integer()}
    @callback open_modal(trigger_id :: String.t(), payload :: map(), opts :: keyword()) ::
                api_result()
    @callback post_ephemeral(
                channel_id :: String.t() | integer(),
                user_id :: String.t() | integer(),
                text :: String.t(),
                opts :: keyword()
              ) :: api_result()
    @callback remove_reaction(
                channel_id :: String.t() | integer(),
                message_id :: String.t() | integer(),
                emoji :: String.t(),
                opts :: keyword()
              ) :: api_result()
    @callback send_file(channel_id :: String.t() | integer(), upload :: map(), opts :: keyword()) ::
                api_result()
    @callback send_message(
                channel_id :: String.t() | integer(),
                text :: String.t(),
                opts :: keyword()
              ) :: api_result()
    @type api_result() :: {:error, term()} | {:ok, boolean() | map()}
  end

  public_api Jido.Chat.Slack.Transport.ReqClient do
  end
end
