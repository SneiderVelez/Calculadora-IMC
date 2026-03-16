# Calculadora de IMC (Indice de Masa Corporal)

Este proyecto es una Calculadora de IMC desarrollada en Flutter.

## ¿Qué hace esta aplicación?
Es una aplicación sencilla que sirve para calcular si una persona se encuentra en un peso saludable. Los datos requeridos son:
* Peso en kilos.
* Altura en metros.

Al presionar el botón de calcular, la aplicación aplica la fórmula del IMC y muestra el resultado numérico junto con la categoría correspondiente (Bajo peso, Normal, Sobrepeso u Obesidad).

##  ¿Cómo está hecha?
* Utiliza un StatefulWidget ya que la interfaz necesita actualizarse al mostrar el resultado.
* Emplea formularios para ingresar los datos, incluyendo validaciones para evitar campos vacíos o números negativos.
* Usa la función setState para actualizar los resultados en la pantalla.

## ¿Cómo probarla?
Para ejecutar el proyecto:
1. Tener Flutter instalado.
2. Abrir el proyecto en un editor de codigo.
3. Ejecutar el comando flutter run en la terminal.
