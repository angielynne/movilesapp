// 1. Clase Persona con atributos de nuestra preferencia.
class Persona {
  /* Opción 1: Constructor "clásico" con asignación manual (this.nombre = pNombre)
  String nombre = '';
  int edad = 0;
  String ciudad = '';

  Persona(String pNombre, int pEdad, String pCiudad) {
    this.nombre = pNombre;
    this.edad = pEdad;
    this.ciudad = pCiudad;
  }
  */

  /* Opción 2: Constructor con parámetros posicionales abreviados (this.x)
  String nombre;
  int edad;
  String ciudad;

  Persona(this.nombre, this.edad, this.ciudad);
  */

  // Opción 3 (la que usamos): Constructor con parámetros nombrados,
  // algunos requeridos y otros con valor por defecto.
  String nombre;
  int edad;
  String ciudad;

  // 2. Constructor que recibe dichos atributos.
  Persona({required this.nombre, this.edad = 0, this.ciudad = 'Sin ciudad'});

  // 3. Constructor con nombre personalizado que recibe datos en forma JSON.
  Persona.fromJson(Map<String, dynamic> json)
      : nombre = json['nombre'] ?? 'Nombre desconocido',
        edad = json['edad'] ?? 0,
        ciudad = json['ciudad'] ?? 'Ciudad desconocida';

  // 4. Sobrescribimos toString para imprimir usando interpolación de string.
  @override
  String toString() {
    return 'Persona{nombre: $nombre, edad: $edad años, ciudad: $ciudad}';
  }

  // 5. Función tradicional CON parámetros (método de instancia).
  String saludar(String saludo) {
    return '$saludo, mi nombre es $nombre y tengo $edad años.';
  }

  // 5. Función tradicional SIN parámetros (método de instancia).
  bool esMayorDeEdad() {
    return edad >= 18;
  }

  // 6. Función de flecha CON parámetros.
  String presentarEnCiudad(String pais) => '$nombre vive en $ciudad, $pais.';

  // 6. Función de flecha SIN parámetros.
  String iniciales() => nombre.isNotEmpty ? nombre[0].toUpperCase() : '';
}

// 7. Pruebas en el método void main().
void main() {
  // --- Constructor normal (todos los campos) ---
  final persona1 = Persona(nombre: 'Tony Stark', edad: 48, ciudad: 'Bogotá');
  print(persona1); // usa el toString() con interpolación

  // --- Constructor normal usando solo el parámetro requerido ---
  // (edad y ciudad toman sus valores por defecto: 0 y 'Sin ciudad')
  final empSinDatos = Persona(nombre: 'Ivan');
  print(empSinDatos);

  // --- Constructor con nombre (fromJson) ---
  final Map<String, dynamic> rawJson = {
    'nombre': 'Logan',
    'edad': 40,
    'ciudad': 'Medellín',
  };

  final persona2 = Persona.fromJson(rawJson);
  print(persona2);

  // Probamos fromJson con datos incompletos (para validar los valores por defecto)
  final persona3 = Persona.fromJson({'nombre': 'Ivan'});
  print(persona3);

  print('--------------------------------------------------');

  // --- Funciones tradicionales ---
  print(persona1.saludar('Hola')); // con parámetros
  print('${persona1.nombre} es mayor de edad: ${persona1.esMayorDeEdad()}'); // sin parámetros

  // --- Funciones de flecha ---
  print(persona2.presentarEnCiudad('Colombia')); // con parámetros
  print('Inicial de ${persona2.nombre}: ${persona2.iniciales()}'); // sin parámetros
}
