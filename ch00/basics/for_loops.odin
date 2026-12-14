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
	fmt.println("\nAnother way to use a for loop")

	for j in 0 ..< 10 { 	// can use 0 ..=10, using range in odin
		fmt.print(j)
	}
	fmt.println()

	// using label on nested for loops
	outer: for x in 0 ..= 10 {
		for y in 0 ..= 10 {
			if y % 5 == 0 && y != 0 {
				fmt.println()
			}
			if x == 5 && y == 5 {
				break outer
			}
			fmt.print(x, y, ",")
		}
	}
}
