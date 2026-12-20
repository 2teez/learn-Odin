package array_progr

import "core:fmt"

Vector3 :: [3]f32 // use as alias

main :: proc() {
	// there is no oprator overloading in odin
	// so we use array programming
	arr1 := Vector3{1, 7, 4}
	arr2 := Vector3{0, 2, 1}
	add_rlt := arr1 + arr2
	fmt.println(
		add_rlt,
		/*scalar multiplication*/
		arr2 * 5,
	)
	// use FDA
	arr3: [dynamic; 10]int
	append(&arr3, 10)
	fmt.printfln("len: %v", len(arr3))
	fmt.println(arr3)

	append(&arr3, 8)
	fmt.printfln("len: %v", len(arr3))
	fmt.println(arr3)

	append(&arr3, 6)
	fmt.printfln("len: %v", len(arr3))
	fmt.println(arr3)

	// empty the fixes dynamic array
	arr3 = {}
	fmt.printfln("len: %v", len(arr3))
	fmt.println(arr3)
}
