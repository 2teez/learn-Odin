package basics

import "core:fmt"

main :: proc() {
	// using procedure
	result := is_bigger_than(3, 8)
	fmt.println(result)

	// if statement
	number := 7
	if number == 7 {
		fmt.println("number 7 is my lucky number")
	}

	// calling main2 procedure
	main2()
}

is_bigger_than :: proc(number: int, compare_to: int) -> bool {
	return number > compare_to
}
