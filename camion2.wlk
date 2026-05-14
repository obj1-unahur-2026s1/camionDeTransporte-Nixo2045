import cosas2.*
object camion {
    const cosasCargadas = []

    method cargarCosa(unaCosa) { 
        cosasCargadas.add(unaCosa) 
        unaCosa.consecuenciaDeLaCarga()
    }
    method descargarCosa(unaCosa) { cosasCargadas.remove(unaCosa) }
    method cargarCosas(listaDeCosas) { 
        cosasCargadas.forEach({p => self.cargarCosa(p)})
    }

    method peso() = 1000 + cosasCargadas.sum({ p => p.peso() })
    method todosLosPesosSonPares() = cosasCargadas.all({ p => p.peso().even() })
    method hayAlgunaCosaQuePesa(unPeso) = cosasCargadas.any({ p => p.peso() == unPeso })
    method primeraCosaCargadaConNivelDePeligrosidadIgualA(peligrosidad) = cosasCargadas.findOrDefault({ p => p.nivelDePeligrosidad() == peligrosidad }, "No hay cosa")
    method cosasQueSuperanPeligrosidad(peligrosidad) = cosasCargadas.filter({ p => p.nivelDePeligrosidad() > peligrosidad})
    method cosasCargadasQueSuperanPeligrosidadDeCosa(unaCosa) = self.cosasQueSuperanPeligrosidad(unaCosa.nivelDePeligrosidad())
    method camionEstaExcedidoDePeso() = self.peso() > 2500
    method puedeCircularEnRuta(nivelMaximo) = !self.camionEstaExcedidoDePeso() and self.cosasQueSuperanPeligrosidad(nivelMaximo).isEmpty()
    method algunaCargaPesaEntre(min, max) = cosasCargadas.any({ p => p.peso().between(min, max) })
    method cosaMasPesadaCargada() = cosasCargadas.max({p => p.peso() })
    method cantidadTotalDeBultos() = cosasCargadas.sum({p => p.bultos()})

}