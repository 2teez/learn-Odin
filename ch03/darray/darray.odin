package darray

import "core:fmt"

main :: proc() {
	// declare a dynamic array
	// the size is not known at compiled time
	darray: [dynamic]int

	// append an item to the first index
	append(&darray, 6)
	fmt.printfln("Length: %v, Capacity: %v", len(darray), cap(darray))
	for num in 0 ..= 7 {
		append(&darray, num)
	}
	fmt.printfln("Length: %v, Capacity: %v", len(darray), cap(darray))
	//
	unordered_remove(&darray, 4)
	fmt.printfln("Length: %v, Capacity: %v, %v", len(darray), cap(darray), darray)
	//
	clear(&darray)
	fmt.printfln("Length: %v, Capacity: %v", len(darray), cap(darray))
	delete(darray)
}
