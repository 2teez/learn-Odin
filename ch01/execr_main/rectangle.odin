package execr_main

Rectangle :: struct {
	x, y: f32,
	width, height: f32,
}

area :: proc(rect: Rectangle) -> f32 {
	return rect.width * rect.height
}

perimeter :: proc(rect: Rectangle) -> f32 {
	return 2 * (rect.width + rect.height)
}
