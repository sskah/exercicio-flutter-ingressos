import 'package:flutter/material.dart';

void main() {
  runApp(const IngressosApp());
}

class IngressosApp extends StatelessWidget {
  const IngressosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const IngressosScreen(),
    );
  }
}

class IngressosScreen extends StatefulWidget {
  const IngressosScreen({super.key});

  @override
  State<IngressosScreen> createState() => _IngressosScreenState();
}

class _IngressosScreenState extends State<IngressosScreen> {
  final TextEditingController _nameController = TextEditingController();

  TipoIngresso ingressoSelecionado = TipoIngresso.arquibancada;

  String selectedValue = 'Palmeiras vs Corinthians';
  bool estacionamento = false;
  bool lanche = false;
  bool camisa = false;
  bool lounge = false;

  int qtdIngressos = 1;
  bool timeCasa = true;

  @override
  void initState() {
    super.initState();

    _nameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: const [
                  Icon(Icons.sports_soccer),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Ingressos para o jogo',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey, width: 1),
                  ),
                ),
                child: DropdownButton<String>(
                  value: selectedValue,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items:
                      ['Palmeiras vs Corinthians', 'Corinthians vs São Paulo']
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedValue = value!;
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Nome do torcedor",
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Tipo de ingresso'),
              ),

              Column(
                children: [
                  RadioListTile<TipoIngresso>(
                    value: TipoIngresso.arquibancada,
                    groupValue: ingressoSelecionado,
                    onChanged: (value) {
                      setState(() {
                        ingressoSelecionado = value!;
                      });
                    },
                    title: const Text("Arquibancada"),
                  ),
                  RadioListTile<TipoIngresso>(
                    value: TipoIngresso.cadeira,
                    groupValue: ingressoSelecionado,
                    onChanged: (value) {
                      setState(() {
                        ingressoSelecionado = value!;
                      });
                    },
                    title: const Text("Cadeira"),
                  ),
                  RadioListTile<TipoIngresso>(
                    value: TipoIngresso.camarote,
                    groupValue: ingressoSelecionado,
                    onChanged: (value) {
                      setState(() {
                        ingressoSelecionado = value!;
                      });
                    },
                    title: const Text("Camarote"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Serviços adicionais'),
              ),

              Column(
                children: [
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: estacionamento,
                    onChanged: (value) {
                      setState(() {
                        estacionamento = value ?? false;
                      });
                    },
                    title: Text(ServicosAdicionais.estacionamento.title),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: lanche,
                    onChanged: (value) {
                      setState(() {
                        lanche = value ?? false;
                      });
                    },
                    title: Text(ServicosAdicionais.lanche.title),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: camisa,
                    onChanged: (value) {
                      setState(() {
                        camisa = value ?? false;
                      });
                    },
                    title: Text(ServicosAdicionais.camisa.title),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: lounge,
                    onChanged: (value) {
                      setState(() {
                        lounge = value ?? false;
                      });
                    },
                    title: Text(ServicosAdicionais.lounge.title),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Torcer para o time da casa?')),
                  Switch(
                    value: timeCasa,
                    onChanged: (value) {
                      setState(() {
                        timeCasa = value;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,
                child: Text('Quantidade $qtdIngressos'),
              ),
              Slider(
                value: qtdIngressos.toDouble(),
                min: 1,
                max: 10,
                onChanged: (value) {
                  setState(() {
                    qtdIngressos = value.toInt();
                  });
                },
              ),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: (){},
                    child: const Text('Comprar ingressos'),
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

enum TipoIngresso {
  arquibancada(title: "Arquibancada", price: 50.0),
  cadeira(title: "Cadeira", price: 90.0),
  camarote(title: "Camarote", price: 160.0);

  final String title;
  final double price;

  const TipoIngresso({required this.title, required this.price});
}

enum ServicosAdicionais {
  estacionamento(title: "Estacionamento", price: 50.0),
  lanche(title: "Lanche incluso", price: 20.0),
  camisa(title: "Camisa do time", price: 160.0),
  lounge(title: "VIP Lounge", price: 90.0);

  final String title;
  final double price;

  const ServicosAdicionais({required this.title, required this.price});
}
