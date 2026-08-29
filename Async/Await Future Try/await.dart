import 'dart:async';
import 'dart:math';

// Clase Pedido
class Pedido {
  int id;
  String producto;

  Pedido(this.id, this.producto);

  @override
  String toString() {
    return 'Pedido ID: $id - Producto: $producto';
  }
}


// Excepcion personalizada para pedido no encontrado
class PedidoNoEncontradoException implements Exception {
  int id;

  PedidoNoEncontradoException(this.id);

  @override
  String toString() {
    return 'El pedido $id no fue encontrado';
  }
}


// Excepcion personalizada para error de conexion
class ErrorConexionException implements Exception {

  @override
  String toString() {
    return 'Error de conexion con la base de datos';
  }
}


// Clase que simula la base de datos
class PedidoService {

  // Pedidos simulados
  List<Pedido> pedidos = [
    Pedido(1, 'Laptop'),
    Pedido(2, 'Teclado'),
    Pedido(3, 'Mouse'),
    Pedido(4, 'Monitor'),
    Pedido(5, 'Audifonos'),
  ];


  // Metodo para buscar un pedido
  Future<Pedido> buscarPedido(int id) async {

    print('Buscando pedido $id...');

    Random random = Random();

    // Simulamos que la busqueda puede tardar entre 1 y 3 segundos
    int tiempo = random.nextInt(3) + 1;

    try {

      // Simulamos la busqueda en la base de datos
      Pedido pedido = await Future.delayed(
        Duration(seconds: tiempo),
        () {

          // Simulamos error de conexion aleatorio
          if (random.nextInt(4) == 0) {
            throw ErrorConexionException();
          }

          // Buscamos el pedido
          for (var pedido in pedidos) {
            if (pedido.id == id) {
              return pedido;
            }
          }

          // Si no existe
          throw PedidoNoEncontradoException(id);
        },
      ).timeout(
        Duration(seconds: 2),
      );

      return pedido;

    } on TimeoutException {
      throw Exception(
        'La busqueda del pedido $id supero los 2 segundos',
      );
    }
  }


  // Metodo para buscar varios pedidos
  Future<List<Pedido>> buscarVariosPedidos(List<int> ids) async {

    print('Buscando varios pedidos...');

    List<Future<Pedido>> busquedas = [];

    for (var id in ids) {
      busquedas.add(buscarPedido(id));
    }

    // Realizamos las busquedas en paralelo
    return await Future.wait(busquedas);
  }
}


// Funcion principal
void main() async {

  print('Inicio Programa');


  // Instanciamos la clase PedidoService
  PedidoService servicio = PedidoService();


  try {

    // Buscamos un pedido
    final pedido = await servicio.buscarPedido(2);

    print('Pedido encontrado: $pedido');

  } on PedidoNoEncontradoException catch (err) {

    print('Tenemos un error: $err');

  } on ErrorConexionException catch (err) {

    print('Tenemos un error: $err');

  } on TimeoutException catch (err) {

    print('Tenemos un error de tiempo: $err');

  } catch (err) {

    print('OPSS!! Estamos bien PENDEJOS : $err');

  } finally {

    print('Fin del try catch');
  }


  print('');
  print('--------------------------------');
  print('');


  // Buscar varios pedidos
  try {

    final pedidos = await servicio.buscarVariosPedidos(
      [1, 2, 3, 4],
    );

    print('Pedidos encontrados:');

    for (var pedido in pedidos) {
      print(pedido);
    }

  } on PedidoNoEncontradoException catch (err) {

    print('Tenemos un error: $err');

  } on ErrorConexionException catch (err) {

    print('Tenemos un error: $err');

  } on TimeoutException catch (err) {

    print('Tenemos un error de tiempo: $err');

  } catch (err) {

    print('OPSS!! Estamos embobados: $err');

  } finally {

    print('Fin de la busqueda de varios pedidos');
  }


  print('Fin Programa');
}
