object pepita {
  var energia = 100
  
  method volar(distancia) { //orden
    energia = energia - 10 - distancia/10
  }

  method descansar() { //orden
    energia = energia + 10 
  }

  method cansada() { //consulta
    return energia < 30
  }

  method comer(alimento) { //orden
    energia = energia + alimento.energiaQueAporta()
  }
}

object pepon{
  var energia = 30
  method comer(alimento) { //orden
      energia = energia + alimento.energiaQueAporta() / 2
    
  }
  method volar(distancia) { //orden
    energia = energia - 20 - 2*distancia
  } 
  method cansada() { //consulta
    return energia < 34
  }

}

object alpiste {

  method energiaQueAporta() { //consulta
    return 25
  }

}
object manzana {
  var madurez = 1

  method madurez(_madurez) { //orden
    madurez = _madurez
  }

  method energiaQueAporta() { //consulta
    return if (madurez < 3) 20 * madurez else 0
  }
}

object rebeca {
  var ave = pepita
  var cenas = 0

  method ave(_ave) { //orden
    ave = _ave
    cenas = 0
  }
  method alimentar(alimento) { //orden
    ave.comer(alimento)
    cenas = cenas + 1
  }

  method cenas() { //consulta
    return cenas
  }

}


