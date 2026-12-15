package execr_main

import "core:fmt"

main :: proc() {

	employees := []Employee {
		{id = 1, name = "Java", salary = 67.34, years_of_service = 43},
		{id = 2, name = "Clojure", salary = 56.08, years_of_service = 13},
		{id = 3, name = "c++", salary = 45.78, years_of_service = 48},
	}

	STARTER:: 0
	employee_with_highest_salary := employees[STARTER]
	highest_salary := employee_with_highest_salary.salary

 	for employee in employees {
    	if employee.salary > highest_salary {
      		employee_with_highest_salary = employee
        	highest_salary = employee.salary
     	}
  	}

	employee_details(employee_with_highest_salary)
	//
	rect := Rectangle {1.2, 3.21, 1.5, 6.2}
	fmt.println(area(rect))
	fmt.println(perimeter(rect))
}
