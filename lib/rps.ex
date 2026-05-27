defmodule Rps do
  def play(move) do
    opponent = Enum.random(["rock", "paper", "scissors"])
    IO.puts "Opponent played #{opponent}"
    judge(move, opponent)
  end

  def judge(move, opponent) do
    case {String.to_atom(move), String.to_atom(opponent)} do
      {move, move} -> :tie
      {:rock, :scissors} -> :win
      {:paper, :rock} -> :win
      {:scissors, :paper} -> :win
      _ -> :lose
    end
  end

  # def judge(move, opponent) do
  #   cond do
  #     move == opponent -> :tie
  #     move == "rock" and opponent == "scissors" -> :win
  #     move == "paper" and opponent == "rock" -> :win
  #     move == "scissors" and opponent == "paper" -> :win
  #     true -> :lose
  #   end
  # end

  # def judge("rock", "scissors"), do: :win
  # def judge("paper", "rock"), do: :win
  # def judge("scissors", "paper"), do: :win
  # def judge(move, opponent) when move == opponent, do: :tie
  # def judge(_, _), do: :lose

end
