defmodule Viajero do
  # Mapa de precios entre 11 ciudades (A-I)
@precios %{
  {"A", "B"} => 850000, {"A", "C"} => 420000, {"A", "D"} => 980000, {"A", "E"} => 610000,
  {"A", "F"} => 750000, {"A", "G"} => 530000, {"A", "H"} => 910000, {"A", "I"} => 700000,
  {"A", "J"} => 640000, {"A", "K"} => 830000,

  {"B", "A"} => 770000, {"B", "C"} => 660000, {"B", "D"} => 530000, {"B", "E"} => 870000,
  {"B", "F"} => 490000, {"B", "G"} => 910000, {"B", "H"} => 600000, {"B", "I"} => 820000,
  {"B", "J"} => 710000, {"B", "K"} => 940000,

  {"C", "A"} => 510000, {"C", "B"} => 900000, {"C", "D"} => 710000, {"C", "E"} => 560000,
  {"C", "F"} => 820000, {"C", "G"} => 640000, {"C", "H"} => 770000, {"C", "I"} => 950000,
  {"C", "J"} => 870000, {"C", "K"} => 670000,

  {"D", "A"} => 630000, {"D", "B"} => 800000, {"D", "C"} => 490000, {"D", "E"} => 950000,
  {"D", "F"} => 540000, {"D", "G"} => 880000, {"D", "H"} => 690000, {"D", "I"} => 890000,
  {"D", "J"} => 920000, {"D", "K"} => 730000,

  {"E", "A"} => 580000, {"E", "B"} => 730000, {"E", "C"} => 640000, {"E", "D"} => 880000,
  {"E", "F"} => 910000, {"E", "G"} => 760000, {"E", "H"} => 670000, {"E", "I"} => 860000,
  {"E", "J"} => 500000, {"E", "K"} => 940000,

  {"F", "A"} => 720000, {"F", "B"} => 610000, {"F", "C"} => 780000, {"F", "D"} => 670000,
  {"F", "E"} => 940000, {"F", "G"} => 850000, {"F", "H"} => 500000, {"F", "I"} => 960000,
  {"F", "J"} => 890000, {"F", "K"} => 710000,

  {"G", "A"} => 910000, {"G", "B"} => 620000, {"G", "C"} => 500000, {"G", "D"} => 830000,
  {"G", "E"} => 710000, {"G", "F"} => 900000, {"G", "H"} => 580000, {"G", "I"} => 780000,
  {"G", "J"} => 870000, {"G", "K"} => 930000,

  {"H", "A"} => 760000, {"H", "B"} => 660000, {"H", "C"} => 700000, {"H", "D"} => 810000,
  {"H", "E"} => 900000, {"H", "F"} => 640000, {"H", "G"} => 870000, {"H", "I"} => 530000,
  {"H", "J"} => 940000, {"H", "K"} => 850000,

  {"I", "A"} => 860000, {"I", "B"} => 690000, {"I", "C"} => 770000, {"I", "D"} => 910000,
  {"I", "E"} => 550000, {"I", "F"} => 870000, {"I", "G"} => 920000, {"I", "H"} => 710000,
  {"I", "J"} => 650000, {"I", "K"} => 890000,

  {"J", "A"} => 900000, {"J", "B"} => 670000, {"J", "C"} => 850000, {"J", "D"} => 530000,
  {"J", "E"} => 960000, {"J", "F"} => 710000, {"J", "G"} => 760000, {"J", "H"} => 580000,
  {"J", "I"} => 870000, {"J", "K"} => 500000,

  {"K", "A"} => 700000, {"K", "B"} => 820000, {"K", "C"} => 640000, {"K", "D"} => 910000,
  {"K", "E"} => 720000, {"K", "F"} => 880000, {"K", "G"} => 660000, {"K", "H"} => 740000,
  {"K", "I"} => 930000, {"K", "J"} => 850000
}

def main do
  ciudades = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K"]
  origen = ingresar_origen("Ingrese el origen deseado (A, B, C, D, E, F, G, H, I, J o K): ")

  rutas = backtrack([origen], ciudades -- [origen], origen)

  generar_mensaje_rutas(rutas)

  rutas_con_costo = costo_total(rutas)

  generar_mensaje_costos(rutas_con_costo)

  mejor_ruta = calcular_mejor_ruta(rutas_con_costo)
  generar_mensaje_mejor_ruta(mejor_ruta)
end

def ingresar_origen(mensaje) do
  posibles = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K"]

  origen =
    mensaje
    |> IO.gets()
    |> String.trim()
    |> String.upcase()

  if origen in posibles do
    origen
  else
    IO.puts("Origen no válido. Debe ser una de: A, B, C, D, E, F, G, H, I, J o K.")
    ingresar_origen(mensaje)
  end
end


  def backtrack(actual, [], origen) do
    [actual ++ [origen]] # ruta completa que vuelve al origen
  end

  def backtrack(actual, restantes, origen) do
    Enum.flat_map(restantes, fn ciudad ->
      backtrack(actual ++ [ciudad], restantes -- [ciudad], origen)
    end)
  end

  def costo_total(rutas) do
    Enum.map(rutas, fn ruta -> {ruta, costo_ruta(ruta)} end)
  end

  def costo_ruta([_]), do: 0

  def costo_ruta([a, b | resto]) do
    cost = Map.get(@precios, {a, b}) || 0
    cost + costo_ruta([b | resto])
  end

  def calcular_mejor_ruta(rutas_con_costo) do
    Enum.min_by(rutas_con_costo, fn {_, costo} -> costo end)
  end

  def generar_mensaje_rutas(rutas) do
    IO.puts("Todas las rutas posibles:")
    Enum.each(rutas, &IO.inspect/1)
  end

  def generar_mensaje_costos(rutas_con_costo) do
    IO.puts("\nCostos de cada ruta:")
    Enum.each(rutas_con_costo, fn {ruta, costo} ->
      IO.puts("#{Enum.join(ruta, " -> ")} = #{costo}")
    end)
  end

  def generar_mensaje_mejor_ruta({mejor_ruta, costo}) do
    IO.puts("\nMejor ruta encontrada:")
    IO.puts("#{Enum.join(mejor_ruta, " -> ")} con costo #{costo}")
  end
end

Viajero.main()
