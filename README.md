# To-Do List App

Welcome to your new simple and clean To-Do List application. This app helps you stay organized by allowing you to create tasks, mark them as complete, and delete them when you are done.

## Features

- **Add Tasks**: Easily create new tasks with a title.
- **Complete Tasks**: Check off tasks as you finish them.
- **Delete Tasks**: Remove tasks you no longer need.
- **Notifications**: Get instant feedback when you add or delete a task.

## Download the App

You can download the latest version of the app for Android here:

[Download APK Release](https://github.com/mahmoud-maher-1/Simple-Todo-List-Application/releases/download/Android/Todo.List.Application.apk)

---

## Technical Documentation

This section provides detailed information for developers and technical users about the architecture, technologies, and testing strategies used in this project.

### Architecture

The application follows a **Clean Feature-First Architecture**. This ensures separation of concerns, scalability, and maintainability.

- **Domain Layer**: Contains the business logic and entities (e.g., `Task` entity). It is independent of any external libraries or UI.
- **Presentation Layer**: Handles the UI and state management.
    - **Bloc**: Manages the state of the application using the `flutter_bloc` library.
    - **Pages/Widgets**: The visual components of the app.

### State Management

We use **flutter_bloc** for state management. This facilitates a predictable state flow and separates the business logic from the UI.

- **TodoBloc**: Handles events like `AddTask`, `DeleteTask`, and `ToggleTaskCompletion`.
- **TodoState**: Represents the current state of the list (e.g., `TodoLoadSuccess` with a list of tasks).

### Toast Notifications

The app uses `BlocListener` to listen for state changes and trigger transient actions like showing a SnackBar when a task is added or deleted.

### Testing

The project includes a comprehensive suite of tests to ensure reliability:

- **Unit Tests**: Verify the logic of the `TodoBloc` and its event handling.
- **Widget Tests**: Verify the UI interactions, including adding tasks, toggling checkboxes, deleting items, and verifying visual feedback.

### Project Structure

The `lib` folder is organized as follows:

- `features/todo`:
    - `domain/entities`: `task.dart`
    - `presentation`:
        - `bloc`: `todo_bloc.dart`, `todo_event.dart`, `todo_state.dart`
        - `pages`: `todo_page.dart`
        - `widgets`: `task_item.dart`
- `main.dart`: The entry point of the application.

### Getting Started for Developers

To run this project locally:

1.  **Prerequisites**: Ensure you have Flutter installed and set up.
2.  **Clone the repository**: Get the code on your machine.
3.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the app**:
    ```bash
    flutter run
    ```
5.  **Run tests**:
    ```bash
    flutter test
    ```
