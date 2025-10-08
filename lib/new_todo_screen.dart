import 'package:flutter/material.dart';
import 'package:to_do_app/tado_data.dart';

class NewTodoScreen extends StatefulWidget {
  const NewTodoScreen({super.key});

  @override
  State<NewTodoScreen> createState() => _NewTodoScreenState();
}

class _NewTodoScreenState extends State<NewTodoScreen> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionDEController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add new todo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(hintText: 'Title'),
                validator: (String? value){
                  if(value ?.trim().isEmpty ?? true){
                    return 'Enter a valid title';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descriptionDEController,
                decoration: InputDecoration(hintText: 'Description'),
                validator: (String? value){
                  if(value ?.trim().isEmpty ?? true){
                    return 'Enter a valid description';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.maxFinite,
                  child: ElevatedButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate() == false){
                        return;
                      }

                      Todo todo = Todo(
                        title: _titleTEController.text.trim(),
                        description: _descriptionDEController.text.trim(),
                        status: 'Pending',
                        createDate: DateTime.now(),
                      );
                      Navigator.pop(context, todo);
                    },
                    child: Text('Save'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
