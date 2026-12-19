package pract_pointer

Employee :: struct {
	id:     int,
	name:   string,
	salary: f32,
}

new_employee :: proc(id: int, name: string, salary: f32) -> Employee {
	return Employee{id, name, salary}
}

change_salary :: proc(emp: ^Employee, new_salary: f32) {
	if emp == nil {
		return
	}
	emp^.salary += new_salary
}
