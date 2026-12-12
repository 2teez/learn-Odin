package basics

import "core:fmt"

main :: proc() {
	result := is_bigger_than(3, 8)
	fmt.println(result)
}

is_bigger_than :: proc(number: int, compare_to: int) -> bool {
	return number > compare_to
}
