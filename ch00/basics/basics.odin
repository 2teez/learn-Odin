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

	// using arrays
	arrays := []int{23, 90, 78, 4, -1, 23, 81}
	cmp := 4
	for n in arrays {
		fmt.printfln("%v is bigger than %v is %v", n, cmp, is_bigger_than(n, cmp))
		// delibrately assigning bool result of a condition
		// in odin programming language
		condition := is_bigger_than(cmp, n)
		if condition {
			fmt.printfln("%v is smaller than %v", n, cmp)
		}
	}
}

is_bigger_than :: proc(number: int, compare_to: int) -> bool {
	return number > compare_to
}
