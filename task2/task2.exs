defmodule RouteFinder do
  def find_destination(paths) do
    if Enum.any?(paths, fn {from, to} -> from == to end) do
      "ОШИБКА"
    else
      if has_cycle?(paths) do
        "ОШИБКА"
      else
        starts = MapSet.new(Enum.map(paths, &elem(&1, 0)))
        Enum.find_value(paths, fn {_from, to} ->
          unless MapSet.member?(starts, to), do: to
        end) || "ОШИБКА"
      end
    end
  end

  defp has_cycle?(paths) do
    graph = build_graph(paths)
    all_cities = get_all_cities(paths)

    Enum.any?(all_cities, fn city ->
      has_cycle_from?(city, graph, MapSet.new(), MapSet.new())
    end)
  end

  defp build_graph(paths) do
    Enum.reduce(paths, %{}, fn {from, to}, acc ->
      Map.update(acc, from, [to], &[to | &1])
    end)
  end

  defp get_all_cities(paths) do
    paths
    |> Enum.flat_map(fn {from, to} -> [from, to] end)
    |> Enum.uniq()
  end

  defp has_cycle_from?(city, graph, visited, rec_stack) do
    visited = MapSet.put(visited, city)
    rec_stack = MapSet.put(rec_stack, city)

    neighbors = Map.get(graph, city, [])

      Enum.any?(neighbors, fn neighbor ->
    cond do
      MapSet.member?(rec_stack, neighbor) -> true
      not MapSet.member?(visited, neighbor) ->
        has_cycle_from?(neighbor, graph, visited, rec_stack)
      true -> false
    end
  end)
  end
end

defmodule Main do
  def run do
    #работа с файлами
    #case File.read("input.txt") do
    #  {:ok, content} ->
    #    paths = parse_input(content)
    #    if Enum.empty?(paths) do
    #      IO.puts(:stderr, "Ошибка: пустой ввод")
    #    else
    #      result = RouteFinder.find_destination(paths)
    #      File.write!("output.txt", result <> "\n")
    #    end
    #  {:error, _} ->
    #    IO.puts(:stderr, "Ошибка: не найден input.txt")
    #end

    #Консольный ввод/вывод
    IO.puts("Введите пары маршрутов (Ctrl+D/Z для завершения):")
    paths = read_console_pairs()
    if Enum.empty?(paths) do
      IO.puts(:stderr, "Ошибка: пустой ввод")
    else
      result = RouteFinder.find_destination(paths)
        IO.puts(result)
    end
  end

  #defp parse_input(content) do
  #  content
  #  |> String.split(~r/\s+/, trim: true)
  #  |> Enum.chunk_every(2)
  #  |> Enum.filter(fn x -> length(x) == 2 end)
  #  |> Enum.map(fn [from, to] -> {from, to} end)
  #end

  defp read_console_pairs do
    IO.stream(:stdio, :line)
    |> Enum.flat_map(&String.split(&1, ~r/\s+/, trim: true))
    |> Enum.chunk_every(2)
    |> Enum.filter(fn x -> length(x) == 2 end)
    |> Enum.map(fn [from, to] -> {from, to} end)
  end
end

Main.run()
