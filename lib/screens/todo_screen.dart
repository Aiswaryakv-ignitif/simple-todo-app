import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  @override
  State<TodoScreen> createState() => TodoScreenState();
}

class TodoItem {
  String title;
  bool isDone;
  bool isEditing;

  TodoItem({required this.title, this.isDone = false, this.isEditing = false});
}

class TodoScreenState extends State<TodoScreen> {
  List<TodoItem> items = [];
  final TextEditingController addController = TextEditingController();
  final TextEditingController editController = TextEditingController();

  void addItem() {
    if (addController.text.trim().isEmpty) return;

    setState(() {
      items.insert(0, TodoItem(title: addController.text.trim()));
    });

    addController.clear();
  }

  
  @override
  void dispose() {
    addController.dispose();
    editController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 227, 239),
      appBar: AppBar(
        title: const Text(
          'My To-Do List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 202, 227, 239),
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Expanded(
            child: ReorderableListView.builder(
              itemCount: items.length,
              buildDefaultDragHandles: false,
              onReorder: (int oldIndex, int newIndex) {
                if (newIndex > oldIndex) {
                  newIndex -= 1;
                }

                //  Find the "Border" (the first completed task)
                // If no items are done, boundary is the end of the list
                int boundaryIndex = items.indexWhere((item) => item.isDone);
                if (boundaryIndex == -1) boundaryIndex = items.length;

                if (!items[oldIndex].isDone && newIndex < boundaryIndex) {
                  setState(() {
                    final item = items.removeAt(oldIndex);
                    items.insert(newIndex, item);
                  });
                }
              },

              itemBuilder: (context, index) {
                final item = items[index];
                final bool isDraggable = !item.isDone; //false cases

                Widget cardContent = Card(
                  key: ValueKey(item),
                  color: item.isDone
                      ? const Color.fromARGB(255, 202, 227, 239)
                      : CupertinoColors.extraLightBackgroundGray,

                  //margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        if (!item.isEditing)
                          Checkbox(
                            activeColor: Colors.blueAccent,
                            checkColor: Colors.white,
                            value: item.isDone,
                            onChanged: (bool? value) {
                              setState(() {
                                item.isDone = !item.isDone;

                                if (item.isDone) {
                                  final doneItem = items.removeAt(index);
                                  items.add(doneItem);
                                } else {
                                  items[index].isDone =
                                      true; //to keep the checkbox checked
                                  return;
                                }
                              });
                            },
                          ),
                        const SizedBox(width: 10),

                        Expanded(
                          child: item.isEditing
                              ? TextField(
                                  controller: editController,
                                  autofocus: true,
                                  decoration: const InputDecoration(
                                    hintText: "Edit task...",
                                  ),
                                )
                              : Text(
                                  item.title,
                                  style: TextStyle(
                                    decoration: item.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                        ),

                        SizedBox(width: 10),

                        if (item.isEditing)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  shape: const CircleBorder(),
                                ),
                                icon: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    item.title = editController.text;
                                    item.isEditing = false;
                                  });
                                },
                              ),

                              SizedBox(width: 10),

                              IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  shape: const CircleBorder(),
                                ),
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() => item.isEditing = false);
                                },
                              ),
                            ],
                          )
                        else if (!item.isDone)
                          IconButton(
                            onPressed: () {
                              setState(() {
                                // Reset all other items first so only one edits at a time***
                                for (var i in items) {
                                  i.isEditing = false;
                                }

                                item.isEditing = true;
                                editController.text = item.title;
                              });
                            },
                            icon: const Icon(Icons.edit),
                          ),

                        // if (isDraggable)
                        // const Icon(Icons.drag_handle, color: Colors.grey),
                      ],
                    ),
                  ),
                );

                if (isDraggable && !item.isEditing) {
                  return ReorderableDragStartListener(
                    key: ValueKey(items[index]),
                    index: index,
                    child: cardContent,
                  );
                } else {
                  return cardContent;
                }
              },
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: addController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white, // Background color
                      hintText: "Add new task",
                      hintStyle: TextStyle(color: CupertinoColors.systemGrey),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 20),

                FloatingActionButton(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  mini: true,
                  onPressed: addItem,
                  child: Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
