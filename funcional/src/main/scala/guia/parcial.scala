package guia

object parcial {

  // 1- Implementar en Scala una función
  //campeon(partidos: List[(String, String, String)]): String
  //que reciba como parámetro una lista con los partidos jugados y retorne el equipo con mayor cantidad de puntos.
  //
  //Los partidos tienen el formato (Equipo1, Equipo2, Resultado) y el resultado puede ser el string "Equipo1" o "Equipo2" indicando cuál equipo fue el ganador (no hay empates). Cada partido ganado suma un punto para el equipo correspondiente.

  /*
    campeon(
      List(
        ("Argentina", "Uruguay", "Equipo1"),
        ("Brasil",    "Argentina", "Equipo2"),
        ("Uruguay",   "Paraguay",  "Equipo2")
      )
    ) // => "Argentina"

   */

  def campeon(partidos: List[(String, String, String)]): String = {
    val ganadores = partidos.map {
      case (e1, e2, "Equipo1") => e1
      case (e1, e2, "Equipo2") => e2
    } // List[String]
    val puntajes = ganadores.groupBy(identity).map {
      case (nombre, victorias) => (nombre, victorias.size)
    } // Map[String, Int]

    val ganador = puntajes.maxBy {
      case (equipo, puntaje) => puntaje
    } // [String, Int]

    ganador._1 // String
  }

  def campeones(partidos: List[(String, String, String)]): List[String] = {
    val ganadores = partidos.map {
      case (e1, _, "Equipo1") => e1
      case (_, e2, "Equipo2") => e2
    } // List[String]

    val puntajes = ganadores.groupBy(identity).map {
      case (nombre, victorias) => (nombre, victorias.size)
    } // Map[String, Int]

    val maxPuntos = puntajes.values.max

    puntajes.filter { case (_, puntos) => puntos == maxPuntos }
            .keys
            .toList
  }



  // 2- Implementar una función
  // doblar(l: List[String]): List[String]
  // que recibe una lista como entrada y retorna una lista con los mismos elementos que la original pero aplicando las siguientes reglas:
  //
  //    Eliminar los elementos que tengan más de 10 letras.
  //    Duplicar los elementos que tengan exactamente 4 letras.
  //    Cambiar los elementos con valor "perro" por "sabueso".
  //
  //Ejemplo:
  //
  //doblar(List("hola", "algo", "perro", "pelota", "palabraMuyLarga"))
  //// => List("hola", "hola", "algo", "algo", "sabueso", "pelota")

  def doblar(l: List[String]): List[String] = {
    l.flatMap {
    case w if w.length > 10 => Nil
    case w if w.length == 4 => List(w, w)
    case "perro" => List("sabueso")
    case w => List(w)
    }
  }


  // 3- Dado un texto, crear una función
  //palabraMasFrecuente(texto: String): String
  //que tome el texto como entrada y devuelva la palabra con mayor frecuencia en el texto. Los espacios y el conector "y" no deben ser considerados como palabras válidas.
  //
  //Ejemplos:
  //
  //palabraMasFrecuente("a y b y c y a y a")                         // => "a"
  //palabraMasFrecuente("scala es genial y scala es divertido")     // => "scala"
  //palabraMasFrecuente("perro   gato  perro  y gato  perro")       // => "perro"
  def palabraMasFrecuente(texto: String): String = {
    texto.split(" ")
         .toList
         .filter(palabra => palabra != "y" & palabra != "")
         .groupBy(identity)
         .map {
           case (key, value) => (key, value.length)
         }
         .maxBy(_._2)._1
  }

  //Se quiere escribir una función en Scala:
  //def esSolvente(
  //  consumos:    List[List[(String, String, Int)]],
  //  tiposCambio: Map[String, Int],
  //  saldo:       Int
  //): Boolean
  //
  //Que recibe:
  //
  //    Una lista de listas de tuplas del estilo (nombreConsumo, moneda, valor) que especifica los consumos de una tarjeta de crédito en distintas monedas de los últimos meses.
  //    Un diccionario con la conversión de las distintas monedas a pesos.
  //    El saldo (en pesos) que tiene la cuenta a disposición.
  //
  //Y retorna verdadero si el saldo de la cuenta puede afrontar exitosamente todos los consumos. No se deben tener en cuenta los consumos inválidos, es decir, aquellos cuyo valor sea negativo.
  def esSolvente(
                  consumos: List[List[(String, String, Int)]],
                  tiposCambio: Map[String, Int],
                  saldo: Int
                ): Boolean = {
    consumos
      .flatten // List[(String, String, Int)]
      .foldLeft(0) {
        case (accum, (_, moneda, valor)) if valor > 0 =>
          accum + (valor * tiposCambio.getOrElse(moneda, 0))
        case (accum, _) => accum
      }
      <= saldo
  }


  def mejoresVendedores(ventas: List[(String, Int)]): List[String] = {
    ventas
      .groupBy(_._1) // Map[String, List[String, Int]]
      .view.mapValues(_               // List[String,Int]
                        .map(_._2)    // List[Int]
                        .sum)         // Int
                                      // Map[String, Int]
      .toList                         // List[String, Int]
      .filter(_._2 >= 2000)
      .sortBy(-_._2)
      .map(_._1)                      // List[String]

    val ventasPorVendedor = ventas.groupBy((vendedor, monto) => vendedor)

    val totalesPorVendedor = ventasPorVendedor.map {
      case (key, value) => (key, value.map(_._2).sum)
    }

    totalesPorVendedor.toList.filter((nombre, total) => total >= 2000).sortBy((nombre, total) => -total).map((n, t) => n)

  }

}
