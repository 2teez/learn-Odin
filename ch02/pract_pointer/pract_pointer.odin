package pract_pointer

import "core:fmt"


main :: proc() {
	number := 7
	number_pointer := &number
	number_inc(number_pointer)
	fmt.println(number_pointer, number)
	//
	emp := new_employee(1, "Java Gosling", 234.9)
	fmt.println(emp)
	change_salary(&emp, 34.90)
	fmt.println(emp)
}

number_inc :: proc(number: ^int) {
	number^ += 1
}
