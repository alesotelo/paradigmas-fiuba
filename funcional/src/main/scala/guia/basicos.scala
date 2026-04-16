package guia

import scala.annotation.tailrec

object basicos {

  // 1- Escribir una función entreNumeros(inicio: Int, fin: Int): List[Int] que retorne una lista que incluya todos los números enteros entre inicio y fin, incluyéndolos.
  // simple
  def entreNumeros(inicio: Int, fin: Int): List[Int] = {
    (inicio to fin).toList
  }
  // recursiva
  def entreNumerosRec(inicio: Int, fin: Int): List[Int] = (inicio > fin) match {
    case true => Nil
    case false => inicio :: entreNumerosRec(inicio + 1, fin)
  }
  // usando tail recursion
  def entreNumerosTail(inicio: Int, fin: Int): List[Int] = {
    @tailrec
    def aux(actual: Int, acc: List[Int]): List[Int] = (actual < inicio) match {
      case true => acc
      case false => aux(actual - 1, actual :: acc)
    }
    aux(fin, Nil)
  }

  // 2- Escribir una función repetidos(lista1: List[Int], lista2: List[Int]): List[Int] que retorne una nueva lista que contenga los elementos que están presentes en ambas listas.
  def repetidos(lista1: List[Int], lista2: List[Int]): List[Int] = {
    lista1.filter(lista2.contains)
  }

  // 3- Escribir una función eliminarRepetidos(lista: List[Int]): List[Int] que retorne una nueva lista que contenga los mismos elementos que la original pero sin elementos repetidos.
  def eliminarRepetidos(lista: List[Int]): List[Int] = {
    lista.toSet.toList
  }

  //4- Escribir una función aplicar(lista: List[Int], f: (Int, Int) => Int): List[Int] que retorne una nueva lista que contenga los resultados de aplicar f a cada elemento de lista.
  def aplicar(lista: List[Int], f: (Int, Int) => Int): List[Int] = {
    lista.map( x => f(x, x))
  }

  //5-  Escribir una función sumar(lista: List[Int]): Int que retorne la suma de todos los elementos de la lista.
  def sumar(lista: List[Int]): Int = {
    lista.sum
  }

  def sumaTailRec(lista: List[Int]): Int = {
    @tailrec
    def _sumaTailRec(lista: List[Int], acc: Int): Int = lista match {
      case Nil => acc
      case h :: t => _sumaTailRec(t, acc + h)
    }

    _sumaTailRec(lista, 0)
  }

  def sumaHeadRec(lista: List[Int]): Int = lista match {
    case Nil => 0
    case h::t => h + sumaHeadRec(t)
  }

  //6- Escribir una función dobles(lista: List[Int]): List[Int] que retorne una nueva lista que contenga el doble de cada elemento.
  def dobles(lista: List[Int]): List[Int] = {
    lista.map( x => 2 * x)
  }

  //7- Escribir una función mayoresQue(lista: List[Int], n: Int): List[Int] que retorne una nueva lista que contenga únicamente los elementos mayores a n.
  def mayoresQue(lista: List[Int], n: Int): List[Int] = {
    lista.filter(elem => elem > n)
  }

  //8- Escribir una función longitudes(lista: List[String]): List[Int] que retorne una lista con la longitud de cada palabra.
  def longitudes(lista: List[String]): List[Int] = {
    lista.map(elem => elem.length)
  }






}
