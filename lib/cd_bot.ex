defmodule CDBot do

  use Nostrum.Consumer

  alias Nostrum.Api.Message
  alias Nostrum.Struct.Embed

  def handle_event({:MESSAGE_CREATE, msg, _ws}) do
    cond do
      String.starts_with?(msg.content, "!ping") ->

        # Define the embed
        my_embed =
          %Embed{}
          |> Embed.put_title("Hello!")
          |> Embed.put_description("This is a Nostrum embed.")
          |> Embed.put_color(123456)

        # Send to specific channel
        Message.create(msg.channel_id, embeds: [my_embed])
      String.starts_with?(msg.content, "!ppt") -> Message.create(msg.channel_id, CDBot.Command.Ppt.handle(msg))
      String.starts_with?(msg.content, "!cep") -> Message.create(msg.channel_id, CDBot.Command.Cep.handle(msg))
      String.starts_with?(msg.content, "!dog") -> Message.create(msg.channel_id, CDBot.Command.Dog.handle(msg))
      String.starts_with?(msg.content, "!cat") -> Message.create(msg.channel_id, CDBot.Command.Cat.handle(msg))
      true -> :ignore
    end

    #case msg.content do
    #  "!ping" -> Message.create(msg.channel_id, "pong!")
    #  _ -> :ignore
    #end
  end

end
