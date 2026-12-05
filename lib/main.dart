import 'package:flutter/material.dart';
import 'cadastro_servico_page.dart';

// Lista em memória: cada registro tem bicicleta, marca e servico
final List<Map<String, String>> registros = [
    {
        'bicicleta': 'Speed',
        'marca': 'Caloi',
        'servico': 'Revisão',
    },
];

class OficinaPage extends StatefulWidget {
    const OficinaPage({super.key});

    @override
    State<OficinaPage> createState() {
        return _OficinaPageState();
    }
}

class _OficinaPageState extends State<OficinaPage> {

    // CADASTRO: abre o formulário vazio e adiciona o registro retornado
    Future<void> _adicionar() async {
        final novoRegistro = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(
                builder: (context) => const CadastroServicoPage(),
            ),
        );
        if (novoRegistro != null && mounted) {
            setState(() {
                registros.add(novoRegistro);
            });
        }
    }

    // EDIÇÃO: abre o formulário preenchido e substitui o registro no mesmo índice
    Future<void> _editar(int index) async {
        final registroEditado = await Navigator.push<Map<String, String>>(
            context,
            MaterialPageRoute(
                builder: (context) => CadastroServicoPage(registro: registros[index]),
            ),
        );
        if (registroEditado != null && mounted) {
            setState(() {
                registros[index] = registroEditado;
            });
        }
    }

    // EXCLUSÃO: pede confirmação e remove da lista
    void _excluir(int index) {
        showDialog(
            context: context,
            builder: (context) => AlertDialog(
                title: const Text('Excluir Registro'),
                content: Text('Deseja excluir o registro da bicicleta ${registros[index]['bicicleta']!}?'),
                actions: [
                    TextButton(
                        onPressed: () {
                            Navigator.pop(context);
                        },
                        child: const Text('Cancelar'),
                    ),
                    TextButton(
                        onPressed: () {
                            setState(() {
                                registros.removeAt(index);
                            });
                            Navigator.pop(context);
                        },
                        child: const Text('Excluir'),
                    ),
                ],
            ),
        );
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                centerTitle: true,
                title: const Text('Oficina de Bicicletas'),
            ),
            body: registros.isEmpty
                ? const Center(child: Text('Nenhum registro cadastrado'))
                : ListView.builder(
                    itemCount: registros.length,
                    itemBuilder: (context, index) {
                        return ListTile(
                            onTap: () => _editar(index),
                            leading: const Icon(Icons.pedal_bike),
                            title: Text(registros[index]['bicicleta']!),
                            subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text('Marca: ${registros[index]['marca']!}'),
                                    Text('Serviço: ${registros[index]['servico']!}'),
                                ],
                            ),
                            trailing: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _excluir(index),
                            ),
                        );
                    },
                ),
            floatingActionButton: FloatingActionButton(
                onPressed: _adicionar,
                child: const Icon(Icons.add),
            ),
        );
    }
}

void main() {
    runApp(const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: OficinaPage(),
    ));
}
