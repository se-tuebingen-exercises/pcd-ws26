
send(self(), {:a, 1})
send(self(), {:b, 2})

receive do
  {:a, x} -> IO.puts("a: #{x}")
end

receive do
  {:b, y} -> IO.puts("b: #{y}")
end

