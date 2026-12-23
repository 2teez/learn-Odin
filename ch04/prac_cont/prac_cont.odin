package prac_cont

import "core:fmt"
import _ "core:slice"

main :: proc() {
	// make a copy of a data using pointer
	person1 := make_person("java", 23)
	//person2 := new(Person)  // useless
	person2 := person1; person2.age += 1
	fmt.printfln("Person1: %v, Person2: %v", person1, person2)
	free(person1) // no need to free person2 which points to the same location
	p1 := Person{"clojure", 12}
	p2 := p1; p2.age += 1
	fmt.printfln("P1: %v, P2: %v", p1, p2)
}

Person :: struct {
	name: string,
	age:  int,
}

make_person :: proc(name: string, age: int) -> ^Person {
	person := new(Person)
	person^ = {name, age}
	return person
}
