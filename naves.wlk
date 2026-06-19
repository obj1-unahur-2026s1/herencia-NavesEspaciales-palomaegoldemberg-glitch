class Nave{
    var property velocidad
    var property direccion
    var property pasajeros
    var property combustible
    method acelerar(cant) {self.velocidad(cant + velocidad)} 
    method desacelerar(cant) {self.velocidad(velocidad - cant)} 
    method irHaciaElSol() { direccion = 10 }
    method escaparDelSol() { direccion = -10 }
    method ponerseParaleloAlSol() { direccion = 0 }
    method acercarseUnPocoAlSol() {self.direccion(1 + direccion)}
    method alejarseUnPocoDelSol() {self.direccion(direccion - 1)}
    method velocidad(nuevaVelocidad) {velocidad = nuevaVelocidad.max(0).min(100000)} //filtro para acelerar y desacelerar(primero hace la +/- y dsp controla)
    method direccion(nuevaDireccion) {direccion = nuevaDireccion.max(-10).min(10)} //filtro
    method prepararViaje() {self.cargarCombustible(30000) self.acelerar(5000)}
    method cargarCombustible(litros) {combustible += litros}
    method descargarCombustible(litros) {combustible -= litros}  
    method estaTranquila()= combustible >= 4000 && velocidad < 12000
    method recibirAmenaza(){
      self.escapar()
      self.avisar()
    }
    method escapar()
    method avisar() 
    method estaDeRelajo() = self.estaTranquila() && self.tienePocaActividad()
    method tienePocaActividad()  
}

class NavesBaliza inherits Nave{
    var colorBaliza
    var cambiosDeColor
    method cambiarColorDeBaliza(colorNuevo) { 
      colorBaliza = colorNuevo
      cambiosDeColor += 1 
    }
    override method prepararViaje(){
      super()
      self.cambiarColorDeBaliza("verde")
      self.ponerseParaleloAlSol()
    }
    override method estaTranquila() =
      super() &&
      colorBaliza != "rojo"
    override method escapar() {self.irHaciaElSol()}
    override method avisar() {self.cambiarColorDeBaliza("rojo")}
    override method tienePocaActividad() {
      cambiosDeColor == 0
    } 
}

class NavesDePasajeros inherits Nave{
  var property racionesDeComida = 0
  var property racionesDeBebida = 0

  method cargarComida(cant){ racionesDeComida += cant}
  method descargarComida(cant){ racionesDeComida -= cant }
  method cargarBebida(cant){ racionesDeBebida += cant}
  method descargarBebida(cant){ racionesDeBebida -= cant }
  override method prepararViaje(){
    super() 
    self.cargarComida(4 * pasajeros) 
    self.cargarBebida(6 * pasajeros) 
    self.acercarseUnPocoAlSol()
  }
  override method escapar() { self.velocidad(velocidad * 2) }
  override method avisar() {
    racionesDeBebida -= 2
    racionesDeComida -= 1
  }
  override method tienePocaActividad() {
    racionesDeComida < 50
  }
}

class NavesDeCombate inherits Nave{
  var visible = true
  method ponerseInvisible() {visible = false}
  method ponerseVisible() {visible = true} 
  method estaInvisible() = not visible  

  var tieneMisiles = false
  method desplegarMisiles() {tieneMisiles = true}
  method replegarMisiles() {tieneMisiles = false}
  method misilesDesplegados() = tieneMisiles

  const mensajes = []
  method emitirMensaje(mensaje) {mensajes.add(mensaje)} 
  method mensajesEmitidos() {mensajes}
  method primerMensajeEmitido() {mensajes.first()}
  method ultimoMensajeEmitido() {mensajes.last()}
  method esEscueta() {mensajes.all({mensaje => mensaje.size() < 30})} 
  method emitioMensaje(mensaje) {mensajes.contains(mensaje)}
  override method prepararViaje(){
    super()
    self.ponerseVisible()
    self.replegarMisiles()
    self.acelerar(15000)
    self.emitirMensaje("Saliendo en misión")
  }
  override method estaTranquila() =
    super() &&
    not self.misilesDesplegados()
  override method escapar() {
    self.acercarseUnPocoAlSol()
    self.acercarseUnPocoAlSol()
  }
  override method avisar() {self.emitirMensaje("Amenaza recibida")} 
}

class NaveHospital inherits NavesDePasajeros{
  var estanPreparadosQuirofanos = true
  method tienePreparadosQuirofanos() {estanPreparadosQuirofanos = true}
  method noTienePreparadosQuirofanos() {estanPreparadosQuirofanos = false}   
  override method estaTranquila() =
    super() &&
    not estanPreparadosQuirofanos
  override method recibirAmenaza() {
    super()
    estanPreparadosQuirofanos = true
  }
}

class NaveSigilosa inherits NavesDeCombate{
  override method estaTranquila() =
    super() &&
    not self.estaInvisible() 
  override method escapar(){
    super()
    self.desplegarMisiles()
    self.ponerseInvisible()
  }
}
