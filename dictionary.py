#7
students = {
    "Anil": {"Marks": 89, "Grade": "A"},
    "Rahul": {"Marks": 95, "Grade": "A+"},
    "Priya": {"Marks": 82, "Grade": "B"},
    "Sneha": {"Marks": 91, "Grade": "A"},
    "Kiran": {"Marks": 78, "Grade": "C"}
}

print("Student Details:\n")

for name, details in students.items():
    print("Name:", name)
    print("Marks:", details["Marks"])
    print("Grade:", details["Grade"])
    print()

highest = max(students, key=lambda x: students[x]["Marks"])

print("Top Student:", highest)
print("Marks:", students[highest]["Marks"])
