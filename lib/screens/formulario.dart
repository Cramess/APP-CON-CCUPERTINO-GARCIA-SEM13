import 'package:flutter/cupertino.dart';

class FormularioProductoScreen extends StatefulWidget {
  const FormularioProductoScreen({super.key});

  @override
  State<FormularioProductoScreen> createState() =>
      _FormularioProductoScreenState();
}

class _FormularioProductoScreenState
    extends State<FormularioProductoScreen> {

  final List<Map<String, String>> productos = [];

  void mostrarFormulario({int? index}) {
    final nombreController = TextEditingController(
      text: index != null ? productos[index]["nombre"] : "",
    );

    final precioController = TextEditingController(
      text: index != null ? productos[index]["precio"] : "",
    );

    final stockController = TextEditingController(
      text: index != null ? productos[index]["stock"] : "",
    );

    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text(
            index == null
                ? "Nuevo Producto"
                : "Editar Producto",
          ),
          content: Column(
            children: [
              const SizedBox(height: 10),

              CupertinoTextField(
                controller: nombreController,
                placeholder: "Nombre",
              ),

              const SizedBox(height: 10),

              CupertinoTextField(
                controller: precioController,
                placeholder: "Precio",
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 10),

              CupertinoTextField(
                controller: stockController,
                placeholder: "Stock",
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(
              child: const Text("Cancelar"),
              onPressed: () => Navigator.pop(context),
            ),
            CupertinoDialogAction(
              child: Text(
                index == null
                    ? "Guardar"
                    : "Actualizar",
              ),
              onPressed: () {
                setState(() {
                  if (index == null) {
                    productos.add({
                      "nombre": nombreController.text,
                      "precio": precioController.text,
                      "stock": stockController.text,
                    });
                  } else {
                    productos[index] = {
                      "nombre": nombreController.text,
                      "precio": precioController.text,
                      "stock": stockController.text,
                    };
                  }
                });

                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  void eliminarProducto(int index) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text("Eliminar"),
        content: const Text(
          "¿Desea eliminar este producto?"
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text("Cancelar"),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text("Eliminar"),
            onPressed: () {
              setState(() {
                productos.removeAt(index);
              });

              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void mostrarOpciones(int index) {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => CupertinoActionSheet(
        title: Text(productos[index]["nombre"]!),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              mostrarFormulario(index: index);
            },
            child: const Text("Editar"),
          ),
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context);
              eliminarProducto(index);
            },
            child: const Text("Eliminar"),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: const Text("Cancelar"),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Productos'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => mostrarFormulario(),
          child: const Icon(
            CupertinoIcons.add_circled_solid,
            size: 30,
          ),
        ),
      ),
      child: SafeArea(
        child: productos.isEmpty
            ? const Center(
                child: Text(
                  'No hay productos registrados',
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: productos.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => mostrarOpciones(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            CupertinoIcons.cube_box_fill,
                            size: 35,
                            color: CupertinoColors.systemPurple,
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  productos[index]["nombre"]!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Precio: S/. ${productos[index]["precio"]}",
                                ),
                                Text(
                                  "Stock: ${productos[index]["stock"]}",
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            CupertinoIcons.ellipsis_circle,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}