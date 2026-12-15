package execr_main

import "core:fmt"

Employee :: struct {
	id:               int,
	name:             string,
	salary:           f32,
	years_of_service: int,
}

employee_details :: proc(emp: Employee) {
	fmt.println(emp)
}
