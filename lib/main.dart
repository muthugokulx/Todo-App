// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter/material.dart';

// // class CounterCubit extends Cubit<int> {
// //   CounterCubit() : super(0);

// //   void increment() => emit(state + 1);
// //   void decrement() => emit(state - 1);
// // }

// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       home: BlocProvider(
// //         create: (context) => CounterCubit(),
// //         child: const CounterPage(),
// //       ),
// //     );
// //   }
// // }

// // // class CounterPage extends StatelessWidget {
// //   const CounterPage({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Counter Using Cubit")),
// //       body: Center(
// //         child: BlocBuilder<CounterCubit, int>(
// //           builder: (context, count) {
// //             return Text("$count", style: TextStyle(fontSize: 40));
// //           },
// //         ),
// //       ),
// //       floatingActionButton: Row(
// //         mainAxisAlignment: MainAxisAlignment.end,
// //         children: [
// //           FloatingActionButton(
// //             onPressed: () => context.read<CounterCubit>().decrement(),
// //             child: Icon(Icons.remove),
// //           ),
// //           SizedBox(width: 16),
// //           FloatingActionButton(
// //             onPressed: () => context.read<CounterCubit>().increment(),
// //             child: Icon(Icons.add),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// //Events
// abstract class CounterEvent {}

// class IncrementEvent extends CounterEvent {}

// class DecrementEvent extends CounterEvent {}

// class CounterBloc extends Bloc<CounterEvent, int> {
//   CounterBloc() : super(0) {
//     //When Increment Events Recived

//     on<IncrementEvent>((event, emit) {
//       emit(state + 1);
//     });

//     on<DecrementEvent>((event, emit) {
//       emit(state - 1);
//     });
//   }
// }

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "Counter Bloc",
//       home: BlocProvider(
//         create: (_) => CounterBloc(),
//         child: const CounterPage(),
//       ),
//     );
//   }
// }

// class CounterPage extends StatelessWidget {
//   const CounterPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text("CounterBloc")),
//     body: Center(
//       child: BlocBuilder<CounterBloc, int>(builder: (context, count){
//         return Text("$count", style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold),);
//       }),
//     ),);
//   }
// }

import 'counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Todo BLoC",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(create: (_) => TodoBloc(), child: const TodoPage()),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();

  void _add() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    context.read<TodoBloc>().add(AddTodo(text));
    _controller.clear();
  }

  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo BLoC")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _add(),
                    decoration: InputDecoration(
                      hintText: "Add a New Todo",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _add, child: const Text("Add")),
              ],
            ),
          ),

          //Todo List
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                if (state.todos.isEmpty) {
                  return const Center(child: Text("No Todos Yet"));
                }
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: state.todos.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, index) {
                    final todo = state.todos[index];
                    return ListTile(
                      leading: Checkbox(
                        value: todo.completed,
                        onChanged: (_) =>
                            context.read<TodoBloc>().add(ToggleTodo(todo.id)),
                      ),
                      title: Text(
                        todo.title,
                        style: TextStyle(
                          decoration: todo.completed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      trailing: IconButton(
                        onPressed: () =>
                            context.read<TodoBloc>().add(DeleteTodo(todo.id)),
                        icon: Icon(Icons.delete),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
