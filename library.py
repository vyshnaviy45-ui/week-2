#11
class Library:
    def __init__(self):
        self.books = {}

    def add_book(self, book):
        self.books[book] = "Available"
        print(book, "added successfully")

    def issue_book(self, book):
        if book in self.books and self.books[book] == "Available":
            self.books[book] = "Issued"
            print(book, "issued successfully")
        else:
            print("Book not available")

    def return_book(self, book):
        if book in self.books:
            self.books[book] = "Available"
            print(book, "returned successfully")
        else:
            print("Book not found")

    def display_books(self):
        print("\nAvailable Books:")
        for book, status in self.books.items():
            if status == "Available":
                print(book)


library = Library()

while True:
    print("\n1. Add Book")
    print("2. Issue Book")
    print("3. Return Book")
    print("4. Display Available Books")
    print("5. Exit")

    choice = int(input("Enter Choice: "))

    if choice == 1:
        book = input("Enter Book Name: ")
        library.add_book(book)

    elif choice == 2:
        book = input("Enter Book Name: ")
        library.issue_book(book)

    elif choice == 3:
        book = input("Enter Book Name: ")
        library.return_book(book)

    elif choice == 4:
        library.display_books()

    elif choice == 5:
        print("Thank You")
        break

    else:
        print("Invalid Choice")