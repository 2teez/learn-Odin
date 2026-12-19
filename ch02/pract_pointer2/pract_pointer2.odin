package pract_pointer2

import "core:fmt"

Cat :: struct {
	name:  string,
	age:   int,
	color: Cat_color,
}

Cat_color :: enum {
	Black,
	White,
	Grey,
	Orange,
	Calico,
}

main :: proc() {
	my_cat := Cat {
		name  = "Parches",
		age   = 7,
		color = .Calico,
	}

	process_cat_birthday(&my_cat) // increase the cat's age
	fmt.printfln("%v", my_cat)
}

process_cat_birthday :: proc(cat: ^Cat) {
	if cat != nil {
		cat.age += 1
	}
}
