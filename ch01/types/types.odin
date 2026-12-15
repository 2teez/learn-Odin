package types

import "core:fmt"

main :: proc() {
	rect := Rectangle {
		width  = 20,
		height = 10,
	}

	fmt.println(rect)
	// using the struct of person
	p := Player {
		position = {5, 2},
	}
	print_position(p)
	//
	direction := Direction.West
	fmt.println(direction)
}

print_position :: proc(e: Entity) {
	fmt.println(e.position)
}

Direction :: enum {
	North,
	South,
	East,
	West,
}
