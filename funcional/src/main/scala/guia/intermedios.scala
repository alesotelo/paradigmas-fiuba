package guia

object intermedios {

  // 1- Escribir una función buscarElemento(lista: List[Int], elemento:Int): Boolean utilizando match que retorne true si el elemento está presente en la lista, o false en caso contrario.

  def buscarElemento(lista: List[Int], elemento: Int): Boolean = lista match {
    case Nil => false
    case head::tail if head == elemento => true
    case head::tail => buscarElemento(tail, elemento)
  }

  // 2- Escribir una función filtrar(listas:List[List[Int]], n:Int): List[Int] que reciba una lista que contenga listas de enteros y un número n, y filtre los números mayores a n.
  def filtrar(listas: List[List[Int]], n: Int): List[Int] = {
    listas.flatten.filter(numero => numero > n)
  }

  // 3- Escribir una función que reciba un entero n y una lista l y retorne una lista con la diferencia de cada elemento de la lista con respecto a n. Solo debe tener en cuenta los números para los cuales la diferencia es mayor a 10, ignorando el resto.
  def diferencias(n: Int, l: List[Int]): List[Int] = {
    l.map(elems => math.abs(elems - n)).filter(_ > 10)
  }

  def diferencias2(n: Int, l: List[Int]): List[Int] = {
    l.collect {
      case elem if math.abs(elem - n) > 10 => math.abs(elem - n)
    }
  }

  // 4- Definir la función curry, que dada una función de dos argumentos, devuelve su equivalente currificada.
  def curry[A, B, C](f: (A,B) => C): A => (B => C) = {
    (a: A) => (b: B) => f(a,b)
  }

  // 5- Definir la función uncurry, que dada una función currificada de dos argumentos, devuelve su versión no currificada equivalente. Es la inversa de la anterior.
  def uncurry[A, B, C](f: A=>B=>C): (A,B)=>C = {
    (a: A, b: B) => f(a)(b) 
  }
}
