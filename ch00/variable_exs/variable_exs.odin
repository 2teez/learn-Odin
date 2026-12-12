package variable_exs

import "core:fmt"

main :: proc() {
	number := 7
	fmt.println(number) // prints 7
	number = 12
	fmt.println(number) // prints 12
	decimal_number := f32(number) // convert int to f32
	fmt.println(decimal_number)
	an_deci_number := 3.142 // type f64
	f32_number: f32 = 3.142
	fmt.println(an_deci_number, f32_number)
	// constant
	DISCIPLES_NUMBER :: 12 // named constant
	fmt.println(DISCIPLES_NUMBER)
}
