package pract_maps

import "core:fmt"

main :: proc() {
	names_age: map[string]int
	names_age["java"] = 34
	names_age["cpp"] = 40
	fmt.println(names_age)

	name := "java"
	// using a ok syntax
	if age, ok := names_age[name]; ok {
		fmt.println(age, "is part of the collections.")
	}

	has_java := name in names_age
	fmt.println(has_java) // true
	// delete map
	delete(names_age)
}
