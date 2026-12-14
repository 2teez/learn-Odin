
import std;

namespace rectangle_st {
// using struct
struct Rectangle {
  float x{0};
  float y{0};
  float width;
  float height;

  friend std::ostream &operator<<(std::ostream &, const Rectangle &);
};

std::ostream &operator<<(std::ostream &os, const Rectangle &rect) {
  return os << "Rectangle{x: " << rect.x << ",y: " << rect.y
            << " width: " << rect.width << ", height: " << rect.height << "}";
}
} // namespace rectangle_st
//
//  using class
namespace rectangle_cl {
class Rectangle {
public:
  Rectangle(float _width, float _height)
      : x{}, y{}, width{_width}, height{_height} {}
  float get_x() const { return x; }
  float get_y() const { return y; }
  float get_width() const { return width; }
  float get_height() const { return height; }
  friend std::ostream &operator<<(std::ostream &os, const Rectangle &rect) {
    return os << "Rectangle{x: " << rect.get_x() << ",y: " << rect.get_y()
              << " width: " << rect.get_width()
              << ", height: " << rect.get_height() << "}";
  }

private:
  float x{};
  float y{};
  float width{};
  float height{};
};
} // namespace rectangle_cl
//

int main() {
  rectangle_st::Rectangle rect_st{.width = 20, .height = 10};
  std::cout << rect_st << '\n';
  rectangle_cl::Rectangle rect_cl{20, 10};
  std::cout << rect_cl << '\n';
}
