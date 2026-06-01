#1
class Student:
    def __init__(self, name, roll_number, marks):
        self.name = name
        self.roll_number = roll_number
        self.marks = marks

    def display_details(self):
        print("Name:", self.name)
        print("Roll Number:", self.roll_number)
        print("Marks:", self.marks)
        print()

s1 = Student("Anil", 101, 89)
s2 = Student("Rahul", 102, 92)

s1.display_details()
s2.display_details()