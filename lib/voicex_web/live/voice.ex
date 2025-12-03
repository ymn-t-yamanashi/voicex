# my_live_view.ex

defmodule VoicexWeb.Voice do
  use VoicexWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, text: "")}
  end

  def handle_event("update_text", %{"text" => new_text}, socket) do
    {:noreply, assign(socket, text: new_text)}
  end

  def handle_event("speak", %{"text" => text, "speaker-id" => speaker_id}, socket) do
    {:noreply,
     push_event(socket, "synthesize_and_play", %{
       "text" => text,
       "speaker_id" => String.to_integer(speaker_id)
     })}
  end
end
