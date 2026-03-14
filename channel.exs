# Elixir Channel
# 简单的进程通信
parent = self()

spawn(fn ->
  send(parent, {:hello, "world"})
  IO.puts("Sent message")
end)

receive do
  {:hello, msg} -> IO.puts("Received: #{msg}")
end
