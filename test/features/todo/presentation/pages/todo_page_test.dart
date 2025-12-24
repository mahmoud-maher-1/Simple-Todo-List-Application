import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:todo_list_app/features/todo/presentation/pages/todo_page.dart';

void main() {
  group('TodoPage Widget Test', () {
    testWidgets('renders TodoPage with empty state', (tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => TodoBloc(),
          child: const MaterialApp(
            home: TodoPage(),
          ),
        ),
      );

      expect(find.text('To-Do List'), findsOneWidget);
      expect(find.text('No tasks yet. Add one!'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });

    testWidgets('adds a task and shows it in the list', (tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (context) => TodoBloc(),
          child: const MaterialApp(
            home: TodoPage(),
          ),
        ),
      );

      // Tap add button
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify dialog open
      expect(find.text('Add Task'), findsOneWidget);

      // Enter text
      await tester.enterText(find.byType(TextField), 'Test Task 1');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      // Verify task in list
      expect(find.text('Test Task 1'), findsOneWidget);
      expect(find.text('No tasks yet. Add one!'), findsNothing);

      // Verify SnackBar
      expect(find.text('Task "Test Task 1" added'), findsOneWidget);
    });

    testWidgets('deletes a task', (tester) async {
       await tester.pumpWidget(
        BlocProvider(
          create: (context) => TodoBloc(),
          child: const MaterialApp(
            home: TodoPage(),
          ),
        ),
      );

      // Add task first
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Task to Delete');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 4)); // Expire 'added' snackbar
      await tester.pumpAndSettle(); // Finish exit animation

      expect(find.text('Task to Delete'), findsOneWidget);

      // Find delete button and tap
      await tester.tap(find.byIcon(Icons.delete));
      await tester.pump(); // Process tap
      await tester.pump(const Duration(milliseconds: 100)); // Start animation
      // await tester.pumpAndSettle(); // This might drain SnackBar timer

      // Verify task gone
      expect(find.text('Task to Delete'), findsNothing);
      expect(find.text('No tasks yet. Add one!'), findsOneWidget);
      
      // Verify SnackBar
      expect(find.text('Task deleted'), findsOneWidget);
    });
    
    testWidgets('toggles task completion', (tester) async {
       await tester.pumpWidget(
        BlocProvider(
          create: (context) => TodoBloc(),
          child: const MaterialApp(
            home: TodoPage(),
          ),
        ),
      );

      // Add task
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Task to Complete');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      // Check checkbox
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, false);
      
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle(); // Toggle processes and animations

      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, true);
    });
  });
}
