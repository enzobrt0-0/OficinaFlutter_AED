import 'package:flutter/material.dart';

class CadastroServicoPage extends StatefulWidget {
    // Se vier um registro, é edição; se for null, é cadastro novo
    final Map<String, String>? registro;
    const CadastroServicoPage({super.key, this.registro});

    @override
    State<CadastroServicoPage> createState() {
        return _CadastroServicoPageState();
    }
}

class _CadastroServicoPageState extends State<CadastroServicoPage> {

    final bicicletaController = TextEditingController();
    final marcaController = TextEditingController();
    final servicoController = TextEditingController();

    @override
    void initState() {
        super.initState();
        if (widget.registro != null) {
            bicicletaController.text = widget.registro!['bicicleta'] ?? '';
            marcaController.text = widget.registro!['marca'] ?? '';
            servicoController.text = widget.registro!['servico'] ?? '';
        }
    }

    @override
    void dispose() {
        bicicletaController.dispose();
        marcaController.dispose();
        servicoController.dispose();
        super.dispose();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                centerTitle: true,
                title: Text(widget.registro == null ? 'Cadastro de Serviço' : 'Editar Serviço'),
            ),
            body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                    children: [

                        TextField(
                            controller: bicicletaController,
                            decoration: const InputDecoration(
                                labelText: 'Bicicleta',
                                border: OutlineInputBorder(),
                            ),
                        ),

                        const SizedBox(height: 16.0),
                        TextField(
                            controller: marcaController,
                            decoration: const InputDecoration(
                                labelText: 'Marca',
                                border: OutlineInputBorder(),
                            ),
                        ),

                        const SizedBox(height: 16.0),
                        TextField(
                            controller: servicoController,
                            decoration: const InputDecoration(
                                labelText: 'Serviço',
                                border: OutlineInputBorder(),
                            ),
                        ),

                        const SizedBox(height: 16.0),
                        ElevatedButton(
                            onPressed: () {
                                String bicicleta = bicicletaController.text.trim();
                                String marca = marcaController.text.trim();
                                String servico = servicoController.text.trim();

                                // VALIDAÇÃO: campos vazios ou só com espaços
                                if (bicicleta.isEmpty || marca.isEmpty || servico.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text('Atenção! Todos os campos são obrigatórios!'),
                                        ),
                                    );
                                    return;
                                }

                                Navigator.pop(context, {
                                    'bicicleta': bicicleta,
                                    'marca': marca,
                                    'servico': servico,
                                });
                            },
                            child: const Text('Salvar'),
                        ),

                    ],
                ),
            ),
        );
    }
}
