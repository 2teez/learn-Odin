package pract_maps

import "core:fmt"

main :: proc() {
	names_age: map[string]int
	names_age["java"] = 34
	names_age["cpp"] = 40
	fmt.println(names_age)
}
