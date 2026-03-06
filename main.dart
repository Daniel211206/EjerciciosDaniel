import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
     home: CounterPage (),
          );
        }
      }

      class CounterPage extends StatefulWidget {
        const CounterPage ({super.key});

        @override
        State<CounterPage> createState() => _CounterPageState();
      }

      class _CounterPageState extends State<CounterPage> {
        int contador = 0;

        void aumentar(){
          setState(() {
            contador++;
          });
        }

        void restar(){
          setState(() {
            contador--;
          });

        }
        void resetear(){
          setState(() {
            contador=0;
          });
        }

        @override
        Widget build(BuildContext context){
          return Scaffold(
            appBar: AppBar(
              title: const Text("App de practica"),
            ),

        body: Center(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                '$contador',
                style: const TextStyle(
                  fontSize: 50,
                ) ,
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
                ElevatedButton(
                  onPressed: restar,
                   child: const Text("Restar"),
                   
                   ),
                
                  const SizedBox(width:20),

              ElevatedButton(
                onPressed: aumentar, 
                child: const Text("Aumentar"),
                ),
            ],
           ),
             const SizedBox(height: 20),
          
          ElevatedButton(
            onPressed: resetear,
            child: const Text("Reset"),
          )

          ],
         ),
       ),
    ); 
  }
}
