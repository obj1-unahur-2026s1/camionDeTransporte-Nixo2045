object knightRider {
    method peso() = 500
    method nivelDePeligrosidad() = 10
    method bultos() = 1
    method consecuenciaDeLaCarga() {}
}

object bumblebee {
    // Solo puede ser auto o robot
    var formaActual = auto

    method peso() = 800
    method nivelDePeligrosidad() = formaActual.nivelDePeligrosidad()
    method cambiarForma(nuevaForma) { formaActual = nuevaForma }
    method bultos() = 2
    method consecuenciaDeLaCarga() { self.cambiarForma(robot) }
}

object auto{method nivelDePeligrosidad() = 15}
object robot{method nivelDePeligrosidad() = 30}

object paqueteDeLadrillos {
    var cantidad = 5

    method bultos() {
        if(cantidad <= 100) {
            return 1
        }
        else if(cantidad.between(101, 300)) {
            return 2
        }
        else {return 3}
    }
    method cantidad() = cantidad
    method peso() = cantidad * 2
    method nivelDePeligrosidad() = 2
    method consecuenciaDeLaCarga() {cantidad + 12}

    method cambiarCantidad(nuevaCantidad) {cantidad = nuevaCantidad}
}

object arena {
    var property peso = 10

    method nivelDePeligrosidad() = 1 
    method bultos() = 1
    method consecuenciaDeLaCarga() {peso -= 10}
}

object bateria {
    var estaConMisiles = false

    method bultos() = if(estaConMisiles) 2 else 1
    method peso() = if (estaConMisiles) 300 else 200
    method nivelDePeligrosidad() = if (estaConMisiles) 100 else 0
    method cargarYDescargarMisiles() { estaConMisiles = !estaConMisiles } 
    method consecuenciaDeLaCarga() {estaConMisiles = true}
}

object contenedor {
    const cosasContenidas = []

    method bultos() = 1 + self.bultosDeLasCosasDentro()
    method bultosDeLasCosasDentro() = cosasContenidas.sum({p => p.bultos()})
    method peso() = 100 + self.pesoDeTodasLasCosas()
    method pesoDeTodasLasCosas() = cosasContenidas.sum({ p => p.peso()})
    method nivelDePeligrosidad() = if (!cosasContenidas.isEmpty()) self.cosaContenidaMasPeligrosa().nivelDePeligrosidad() else 0
    method cosaContenidaMasPeligrosa() = cosasContenidas.max({ p => p.nivelDePeligrosidad()})
    method consecuenciaDeLaCarga() {cosasContenidas.forEach({p => p.consecuenciaDeLaCarga()})}

    method meterElementos(listaDeElementos) {cosasContenidas.addAll(listaDeElementos)}
}

object residuos {
    var property peso = 10

    method nivelDePeligrosidad() = 200
    method bultos() = 1
    method consecuenciaDeLaCarga() {peso += 15}
}

object embalaje {

    var cosaQueEnvuelve = residuos
    
    method bultos() = 2
    method peso() = cosaQueEnvuelve.peso()
    method nivelDePeligrosidad() = cosaQueEnvuelve.nivelDePeligrosidad() * 0.5
    method cambiarLoQueEnvuelve(nuevaCosa) {cosaQueEnvuelve = nuevaCosa}
    method consecuenciaDeLaCarga() {}
}