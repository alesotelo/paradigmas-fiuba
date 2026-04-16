import guia.basicos._
import guia.intermedios._
import guia.parcial._

entreNumeros(1, 10)
entreNumeros(-5, 5)

entreNumerosRec(1, 10)
entreNumerosRec(-5, 5)

entreNumerosTail(1, 10)
entreNumerosTail(-5, 5)

repetidos(List(1, 2, 3, 4), List(2, 4))

eliminarRepetidos(List(1, 1, 2, 3, 1, 4, 5, 5))

aplicar(List(1, 2, 3, 4), (x, y) => x + y)

sumar((1 to 100).toList)

dobles((1 to 10).toList)

sumaTailRec((1 to 100).toList)

sumaHeadRec((1 to 100).toList)

longitudes(List("a", "bc", "def"))

buscarElemento(List(1, 2, 3, 4, 5), 6)
buscarElemento(List(1, 2, 3, 4, 5), 4)

filtrar(List(List(1, 2, 3), List(4, 5, 6), List(2, 4, 9)), 4)

diferencias(1, List(2, 3, 4, 42, 55, 5))

val consumos1 = List(
  List(("Rappi", "Peso", 7700)),
  List(("Jumbo", "Peso", 10300))
) // Suman 18000 pesos

val consumos2 = List(
  List(("Steam", "Dolar", 20)),
  List(("KLM", "Euro", 100), ("Apple", "Euro", -70))
) // Suman 170000 pesos

val tiposCambio = Map("Peso" -> 1, "Dolar" -> 1000, "Euro" -> 1500)

esSolvente(consumos1, tiposCambio, 10000)    // => false
esSolvente(consumos2, tiposCambio, 5000000)  // => true