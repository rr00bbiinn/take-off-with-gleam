import gleam/float
import gleam/io
import gleam/list
import planets

pub fn main() -> Nil {
  let planets = planets.planets()

  planets
  |> list.each(fn(p) {
    io.println(p.name <> ": " <> float.to_string(p.ev) <> " km/s")
  })
}
