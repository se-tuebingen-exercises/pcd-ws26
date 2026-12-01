
spawn(fn ->
  IO.write("A1 ")
  Process.sleep(0)
  IO.write("A2 ")
end)

spawn(fn ->
  IO.write("B1 ")
  Process.sleep(0)
  IO.write("B2 ")
end)

spawn(fn ->
  IO.write("C1 ")
  Process.sleep(0)
  IO.write("C2 ")
end)

Process.sleep(100)
IO.puts("")

