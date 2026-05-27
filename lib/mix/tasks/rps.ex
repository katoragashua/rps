defmodule Mix.Tasks.Rps do
      @moduledoc "Play with mix rps rock`"
      @shortdoc "Rock Paper Scissors"

      use Mix.Task

      @impl Mix.Task # This is the callback that will be called when the task is run. It tells us that we are implementing the contract defined by Mix.Task.
      def run(args) do
        # IO.inspect(args)
        [move] = args
        IO.puts Rps.play(move)
      end
    end
