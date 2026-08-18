object pepita {
  var energia = 100
  
  method volar(distancia) {
    energia = energia - 10 - distancia/10
  }

  method descansar() {
    energia = energia + 10 
  }

  method cansada() {
    return energia < 30
  }

  method comer(alpiste) {
    energia = energia + alpiste.energiaQueAporta()
  }
}

object alpiste {

  method energiaQueAporta() {
    return 25
  }

}
object manzana {
  var madurez = 1

  method madurez(_madurez) {
    madurez = _madurez
  }
  
  method energiaQueAporta() {
    return if (madurez < 3) 20 * madurez else 0
  }
}
