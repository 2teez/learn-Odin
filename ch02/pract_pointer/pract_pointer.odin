package pract_pointer

import "core:fmt"

main :: proc() {
  number := 7
  number_pointer := &number
  number_inc(number_pointer)
  fmt.println(number_pointer^, number)
}

number_inc :: proc(number: ^int) {
	number^ += 1
}
