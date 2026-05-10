defmodule CDBot.Command.Cat do

  def handle(msg) do
    if msg.content == "!cat" do
      {:ok, response} = HTTPoison.get("https://api.thecatapi.com/v1/images/search")
      {:ok, json} = Jason.decode(response.body)
       Enum.at(json, 0)["url"]
    else
      "Comando inválido, use: !cat"
    end
  end

end
