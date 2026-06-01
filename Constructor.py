#2
class Employee:
    def __init__(self, employee_id, employee_name, salary):
        self.employee_id = employee_id
        self.employee_name = employee_name
        self.salary = salary

    def display(self):
        print("ID:", self.employee_id)
        print("Name:", self.employee_name)
        print("Salary:", self.salary)
        print()

e1 = Employee(1, "John", 50000)
e2 = Employee(2, "David", 60000)
e3 = Employee(3, "Ravi", 55000)

e1.display()
e2.display()
e3.display()