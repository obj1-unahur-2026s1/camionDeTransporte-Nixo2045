object knightRider {
    method peso() = 500
    method nivelDePeligrosidad() = 10
}

object bumblebee {
    // Solo puede ser auto o robot
    var formaActual = auto

    method peso() = 800
    method nivelDePeligrosidad() = formaActual.nivelDePeligrosidad()
    method cambiarForma(nuevaForma) { formaActual = nuevaForma }
}

object auto{method nivelDePeligrosidad() = 15}
object robot{method nivelDePeligrosidad() = 30}

object paqueteDeLadrillos {
    var cantidad = 5

    method cantidad() = cantidad
    method peso() = cantidad * 2
    method nivelDePeligrosidad() = 2

    method cambiarCantidad(nuevaCantidad) {cantidad = nuevaCantidad}
}

object arena {
    var property peso = 1

    method nivelDePeligrosidad() = 1 
}

object bateria {
    var estaConMisiles = false

    method peso() = if (estaConMisiles) 300 else 200
    method nivelDePeligrosidad() = if (estaConMisiles) 100 else 0
    method cargarYDescargarMisiles() { estaConMisiles = !estaConMisiles } 
}

object contenedor {
    const cosasContenidas = []

    method peso() = 100 + self.pesoDeTodasLasCosas()
    method pesoDeTodasLasCosas() = cosasContenidas.sum({ p => p.peso()})
    method nivelDePeligrosidad() = if (!cosasContenidas.isEmpty()) self.cosaContenidaMasPeligrosa().nivelDePeligrosidad() else 0
    method cosaContenidaMasPeligrosa() = cosasContenidas.max({ p => p.nivelDePeligrosidad()})
    
    method meterElementos(listaDeElementos) {cosasContenidas.addAll(listaDeElementos)}
}

object residuos {
    var property peso = 10

    method nivelDePeligrosidad() = 200
}

object embalaje {

    var cosaQueEnvuelve = residuos
    
    method peso() = cosaQueEnvuelve.peso()
    method nivelDePeligrosidad() = cosaQueEnvuelve.nivelDePeligrosidad() * 0.5
    method cambiarLoQueEnvuelve(nuevaCosa) {cosaQueEnvuelve = nuevaCosa}
}