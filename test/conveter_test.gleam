import converter
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn to_nearest_tenth_test() {
  let value = converter.to_nearest_tenth(3.14)
  assert value == 3.1
}

pub fn convert_to_light_seconds() {
  let value = converter.to_light_secs(converter.Miles, 1000.0, 5)
  assert value == 0.00537
}
