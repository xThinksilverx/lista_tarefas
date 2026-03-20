import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const TodoPage(),
    );
  }
}

class Tarefa {
  String titulo;
  bool concluida;

  Tarefa({required this.titulo, this.concluida = false});
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controlador = TextEditingController();
  final List<Tarefa> tarefas = [];

  void adicionarTarefa() {
    if (controlador.text.trim().isEmpty) return;

    setState(() {
      tarefas.add(Tarefa(titulo: controlador.text.trim()));
    });

    controlador.clear();
  }

  void alternarConcluida(int index, bool? valor) {
    setState(() {
      tarefas[index].concluida = valor ?? false;
    });
  }

  // Remover tarefa
  void removerTarefa(int index) {
    setState(() {
      tarefas.removeAt(index);
    });
  }

  @override
  void dispose() {
    controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a1a),
      appBar: AppBar(
        backgroundColor: Colors.green[800],
        title: Text(
          'Lista de Tarefas',
          style: TextStyle(
            color: Colors.yellow[300],
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.yellow[700],
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Text(
              '${tarefas.where((t) => t.concluida).length}/${tarefas.length}',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            color: Color(0xFF2a2a2a),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controlador,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Digite uma nova tarefa...',
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFF3a3a3a),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    onSubmitted: (_) => adicionarTarefa(),
                  ),
                ),
                Container(margin: EdgeInsets.only(left: 12)),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green[700],
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: IconButton(
                    onPressed: adicionarTarefa,
                    icon: Icon(Icons.add, color: Colors.white, size: 28),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: tarefas.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 80,
                          color: Colors.grey[700],
                        ),
                        Container(margin: EdgeInsets.all(12)),
                        Text(
                          'Nenhuma tarefa ainda!',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 18,
                            letterSpacing: 1,
                          ),
                        ),
                        Container(margin: EdgeInsets.all(6)),
                        Text(
                          'Adicione uma tarefa acima.',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: tarefas.length,
                    itemBuilder: (context, index) {
                      final tarefa = tarefas[index];
                      return Container(
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: tarefa.concluida
                              ? Color(0xFF1e3a1e)
                              : Color(0xFF2a2a2a),
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          border: Border.all(
                            color: tarefa.concluida
                                ? Colors.green
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: tarefa.concluida,
                            onChanged: (valor) =>
                                alternarConcluida(index, valor),
                            activeColor: Colors.green,
                            checkColor: Colors.white,
                            side: BorderSide(color: Colors.grey),
                          ),
                          title: Text(
                            tarefa.titulo,
                            style: TextStyle(
                              color: tarefa.concluida
                                  ? Colors.grey
                                  : Colors.white,
                              fontSize: 16,
                              decoration: tarefa.concluida
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: Colors.grey,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => removerTarefa(index),
                            icon: Icon(
                              Icons.delete_outline,
                              color: Colors.red[400],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: adicionarTarefa,
        backgroundColor: Colors.yellow[700],
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}