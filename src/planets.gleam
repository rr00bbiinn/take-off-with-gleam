import gleam/list
import physics/rocketry

pub type PlanetType {
  Rocky
  Gaseous
}

pub type Planet {
  Planet(
    name: String,
    mass: Float,
    radius: Float,
    planet_type: PlanetType,
    ev: Float,
  )
}

pub fn planets() -> List(Planet) {
  planets_raw |> add_escape_velocity()
}

const planets_raw = [
  #("Mercury", 3.3e23, 2.439e6, Rocky),
  #("Venus", 4.86e24, 6.05e6, Rocky),
  #("Earth", 5.972e24, 6.36e6, Rocky),
  #("Mars", 6.41e23, 3.37e6, Rocky),
  #("Jupiter", 1.89e27, 7.14e7, Gaseous),
  #("Saturn", 5.68e26, 6.02e7, Gaseous),
  #("Uranus", 8.68e25, 6.02e7, Gaseous),
  #("Neptune", 1.02e26, 2.47e7, Gaseous),
]

fn add_escape_velocity(planets: List(#(String, Float, Float, PlanetType))) {
  planets
  |> list.map(fn(p) {
    let #(name, mass, radius, planet_type) = p
    let ev = rocketry.escape_velocity(mass, radius)
    Planet(name, mass, radius, planet_type, ev)
  })
}
