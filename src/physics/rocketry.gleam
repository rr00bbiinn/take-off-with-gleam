import converter
import gleam/float
import physics/laws

pub fn escape_velocity(mass, radius: Float) -> Float {
  calculate_escape(mass, radius)
  |> converter.to_km
  |> converter.to_nearest_tenth
}

fn orbital_radius(radius: Float, height: Float) -> Float {
  radius +. height
}

fn calculate_escape(mass: Float, radius: Float) -> Float {
  let result =
    2.0 *. laws.newtons_gravitational_constant *. mass /. radius
    |> float.square_root

  case result {
    Ok(value) -> value
    Error(_) -> 0.0
  }
}
