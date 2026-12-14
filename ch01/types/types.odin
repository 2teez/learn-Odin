package types

import "core:fmt"

main :: proc() {
	rect := Rectangle {
		width  = 20,
		height = 10,
	}

	fmt.println(rect)
}
