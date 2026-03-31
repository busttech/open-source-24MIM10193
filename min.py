import json
import os

FILE_NAME = "tasks.json"


# Load tasks
def load_tasks():
    if not os.path.exists(FILE_NAME):
        return []
    with open(FILE_NAME, "r") as f:
        return json.load(f)


# Save tasks
def save_tasks(tasks):
    with open(FILE_NAME, "w") as f:
        json.dump(tasks, f, indent=4)


# Add task
def add_task(tasks):
    title = input("Enter task: ")
    tasks.append({"title": title, "done": False})
    save_tasks(tasks)
    print("Task added.\n")


# View tasks
def view_tasks(tasks):
    if not tasks:
        print("No tasks found.\n")
        return

    for i, task in enumerate(tasks):
        status = "✔" if task["done"] else "✘"
        print(f"{i + 1}. [{status}] {task['title']}")
    print()


# Mark complete
def complete_task(tasks):
    view_tasks(tasks)
    try:
        index = int(input("Enter task number: ")) - 1
        tasks[index]["done"] = True
        save_tasks(tasks)
        print("Task marked as complete.\n")
    except:
        print("Invalid input.\n")


# Delete task
def delete_task(tasks):
    view_tasks(tasks)
    try:
        index = int(input("Enter task number: ")) - 1
        tasks.pop(index)
        save_tasks(tasks)
        print("Task deleted.\n")
    except:
        print("Invalid input.\n")


# Main menu
def main():
    tasks = load_tasks()

    while True:
        print("==== SMART TASK MANAGER ====")
        print("1. Add Task")
        print("2. View Tasks")
        print("3. Complete Task")
        print("4. Delete Task")
        print("5. Exit")

        choice = input("Enter choice: ")

        if choice == "1":
            add_task(tasks)
        elif choice == "2":
            view_tasks(tasks)
        elif choice == "3":
            complete_task(tasks)
        elif choice == "4":
            delete_task(tasks)
        elif choice == "5":
            print("Exiting...")
            break
        else:
            print("Invalid choice.\n")


if __name__ == "__main__":
    main()
