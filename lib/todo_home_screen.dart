import 'package:flutter/material.dart';
import 'package:todo_app/insert_todo_screen.dart';
import 'package:todo_app/todo.dart';
import 'package:todo_app/widgets/date_card.dart';

class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TodoHomeScreenState();
  }
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  List<Todo> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFA067EA),
      appBar: AppBar(
        backgroundColor: Color(0xFFA067EA),
        leading: Icon(Icons.apps, color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.access_alarm_outlined, color: Colors.white),
          ),
        ],
        centerTitle: true,
        title: Text("14 sept", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text(
                          "Today",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${todoList.length} Tasks",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 50,
                      width: 150,
                      child: ElevatedButton(
                        onPressed: () async {
                          Todo? todo = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => InsertTodoScreen(),
                            ),
                          );
                          if (todo != null) {
                            todoList.add(todo);
                            setState(() {});
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text("Add New", style: TextStyle(fontSize: 20)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(50)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DateCard(),
                        DateCard(),
                        DateCard(),
                        DateCard(),
                      ],
                    ),
                    SizedBox(height: 15),
                    Text("My Tasks", style: TextStyle(fontSize: 25)),
                    SizedBox(height: 15),
                    Expanded(
                      child: ListView.builder(
                        itemCount: todoList.length,
                        itemBuilder: (context, index) {
                          Todo todo = todoList[index];
                          return Card(
                            color: Color(0xFFF1E4FE),
                            elevation: 5,
                            child: ListTile(
                              leading: Flexible(
                                child: Text(
                                  "${todo.fromDate}\nto\n${todo.endDate}",
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                              title: Text(
                                todo.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(todo.subtitle, softWrap: true),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(todo.status),
                                      SizedBox(width: 5),
                                      Text(todo.createdDate),
                                    ],
                                  ),
                                ],
                              ),

                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Checkbox(value: false, onChanged: (value) {}),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
