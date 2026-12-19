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
	// use c style of for loop using `len` to get
	// size of the array iin odin
	length := len(arrays)
	for i := 0; i < length; i += 1 {
		arrays[i] /= 2
	}
	fmt.println(arrays)
}

double_value :: proc(value: ^int) {
	if value != nil {
		value^ *= 2
	}
}
