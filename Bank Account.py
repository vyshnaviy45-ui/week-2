#10
class BankAccount:
    def __init__(self, acc_no, holder, balance):
        self.acc_no = acc_no
        self.holder = holder
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount
        print("Amount Deposited Successfully")

    def withdraw(self, amount):
        if amount <= self.balance:
            self.balance -= amount
            print("Withdrawal Successful")
        else:
            print("Insufficient Balance")

    def check_balance(self):
        print("Current Balance =", self.balance)


account = BankAccount(101, "Anil", 1000)

while True:
    print("\n1.Deposit")
    print("2.Withdraw")
    print("3.Check Balance")
    print("4.Exit")

    choice = int(input("Enter Choice: "))

    if choice == 1:
        amt = float(input("Enter Amount: "))
        account.deposit(amt)

    elif choice == 2:
        amt = float(input("Enter Amount: "))
        account.withdraw(amt)

    elif choice == 3:
        account.check_balance()

    elif choice == 4:
        print("Thank You")
        break

    else:
        print("Invalid Choice")