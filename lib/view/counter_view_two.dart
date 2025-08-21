import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:counter/view_model/counter_viewmodel.dart';

class CounterViewTwo extends StatelessWidget {
  const CounterViewTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterViewModel(), // instancia independiente
      child: Consumer<CounterViewModel>(
        builder: (context, counterViewModel, _) => Scaffold(
          appBar: AppBar(
            title: Text("Contador Con MVVM"),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  "Contador usuarios: ${counterViewModel.count}",
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: counterViewModel.increment,
                      child: Icon(Icons.add),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: counterViewModel.decrement,
                      child: Icon(Icons.remove),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: counterViewModel.reset,
                      child: Icon(Icons.refresh),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}