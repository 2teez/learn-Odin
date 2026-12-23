package darray

import "core:fmt"
import "core:math/rand"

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
	//
	// make a cat
	cat := make_cat("fluffy", 12)
	fmt.println(cat^)
	free(cat)
	//
	// using make to make dynamic array
	ada := make([dynamic]int, 0, 5)
	for n in 0 ..< 5 {
		append(&ada, n)
	}
	fmt.println(ada)
	delete(ada)

	// using context.temp_allocator
	numbers := make([dynamic]int, context.temp_allocator)
	for _ in 0 ..< 100 {
		append(&numbers, rand.int_max(1000))
	}
	counter := 0
	for number in numbers {
		if counter != 0 && counter % 5 == 0 {
			fmt.println()
			counter = 0
		}
		if number > 500 {
			fmt.print(number, " ")
			counter += 1
		}
	}
	fmt.println()
	free_all(context.temp_allocator)
}

Cat :: struct {
	name: string,
	age:  int,
}

make_cat :: proc(name: string, age: int) -> ^Cat {
	// using new to make pointer in odin
	cat := new(Cat)
	cat^ = {
		name = name,
		age  = age,
	}
	return cat
}
