package pract_arrays

import "core:fmt"

main :: proc() {
	arrays := [7]int{45, 89, 2, 9, 1, 23, 56}
	for v, i in arrays {
		fmt.println(v, i)
	}
	// double the values using the addressables
	for &v in arrays {
		double_value(&v)
	}
	fmt.println(arrays)
}

double_value :: proc(value: ^int) {
	if value != nil {
		value^ *= 2
	}
}
