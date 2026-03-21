import gleam/float

pub type Measurement {
  Miles
  Meters
  Feet
  Inches
}

pub fn to_nearest_tenth(val: Float) -> Float {
  float.to_precision(val, 1)
}

pub fn to_km(val: Float) -> Float {
  val /. 1000.0
}

pub fn to_meters(val: Float) -> Float {
  val *. 1000.0
}

pub fn to_light_secs(unit: Measurement, val: Float, precision: Int) -> Float {
  case unit {
    Miles -> val *. 5.36819e-6
    Meters -> val *. 3.335638620368e-9
    Feet -> val *. 1.016702651488166404e-9
    Inches -> val *. 8.472522095734715723e-11
  }
  |> float.to_precision(precision)
}

pub fn seconds_to_hours(val: Float) -> Float {
  val /. 3600.0 |> to_nearest_tenth
}
