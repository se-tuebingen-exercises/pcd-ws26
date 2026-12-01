
pid = spawn(fn ->
  receive do
    message -> IO.puts(message)
  end
end)

send(pid, "world")

send(self(), "hello")

receive do
  message -> IO.puts(message)
end

