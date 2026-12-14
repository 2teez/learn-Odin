package basics

import "core:fmt"

main2 :: proc() {
	// c/c++ like for loop - traditional
	for i := 0; i < 10; i += 1 {
		fmt.print(i)
	}

	fmt.println("\nAgain...")
	// bring the variable i out of the for loop
	i := 0
	for i < 10 {
		fmt.print(i)
		i += 1
	}
	fmt.println()
}
