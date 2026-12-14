package types

Rectangle :: struct {
	x, y:   f32,
	width:  f32,
	height: f32,
}

Entity :: struct {
	id:       int,
	position: [2]f32,
}

Player :: struct {
	using enity: Entity,
	jump:        bool,
}
