#5
class Circle:
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14 * self.radius * self.radius


class Rectangle:
    def __init__(self, length, breadth):
        self.length = length
        self.breadth = breadth

    def area(self):
        return self.length * self.breadth


r = float(input("Enter Radius: "))
circle = Circle(r)

l = float(input("Enter Length: "))
b = float(input("Enter Breadth: "))
rectangle = Rectangle(l, b)

for shape in [circle, rectangle]:
    print("Area =", shape.area())