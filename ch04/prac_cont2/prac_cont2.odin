package prac_cont2

import "core:fmt"
import "core:math/rand"
import "core:slice"

Cat :: struct {
	name: string,
	age:  int,
}

add_cat_of_random_age :: proc(catz: ^[dynamic]Cat, name: string) {
	append(catz, Cat{name = name, age = rand.int_max(12) + 2})
}

print_cats :: proc(catz: []Cat) {
	for cat in catz {
		fmt.printfln("%v", cat)
	}
}

mutate_cats :: proc(catz: []Cat) {
	for &cat in catz {
		cat.age = rand.int_max(12) + 2
	}
}

main :: proc() {
	all_the_cats: [dynamic]Cat
	add_cat_of_random_age(&all_the_cats, "Klucke")
	add_cat_of_random_age(&all_the_cats, "Pontus")
	print_cats(all_the_cats[:])
	mutate_cats(all_the_cats[:])
	print_cats(all_the_cats[:])
	//
	// make a clone for ranges of array
	array := make([dynamic]int, 0, 128)
	make_arrays_of_numbers(&array, 128)
	first_20 := array[:20]
	first_20_cloned := slice.clone(first_20) // allocate memory for shared/clone array
	first_20_cloned[10] = 999
	fmt.println(first_20, first_20_cloned)
	delete(array); delete(first_20_cloned)
}

make_arrays_of_numbers :: proc(a: ^[dynamic]int, len: int) {
	for _ in 0 ..< len {
		append(a, rand.int_max(1000))
	}
}
