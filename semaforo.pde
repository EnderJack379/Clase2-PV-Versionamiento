enum Estado { RED, YELLOW, GREEN }  
Estado estadoActual = Estado.RED;  
boolean haciaVerde = true;  

int duracionRed    = 3000;  
int duracionYellow = 1000;  
int duracionGreen  = 2000;  

int ultimoCambio;  

// Variables para control manual por teclado
boolean modoManual   = false;  
Estado estadoManual  = null;  

void setup() {  
  size(400, 400);  
  ultimoCambio = millis();  
}  

void draw() {  
  // Si no estamos en modo manual, dejamos que la FSM corra
  if (!modoManual) {  
    actualizarEstado();  
  } else {  
    // En modo manual, retenemos el color pulsado
    estadoActual = estadoManual;  
  }  

  mostrarSemaforo();  
}  

void keyPressed() {  
  modoManual = true;  
  if (key == 'R' || key == 'r') {  
    estadoManual = Estado.RED;  
  } else if (key == 'G' || key == 'g') {  
    estadoManual = Estado.GREEN;  
  } else if (key == 'Y' || key == 'y') {  
    estadoManual = Estado.YELLOW;  
  }  
}  

void keyReleased() {  
  modoManual  = false;  
  estadoManual = null;  
  // reiniciamos el temporizador para evitar cambios inmediatos  
  ultimoCambio = millis();  
}  

int duracionActual() {  
  switch (estadoActual) {  
    case RED:    return duracionRed;  
    case YELLOW: return duracionYellow;  
    case GREEN:  return duracionGreen;  
    default:     return 1000;  
  }  
}  

void actualizarEstado() {  
  if (millis() - ultimoCambio < duracionActual()) return;  

  switch (estadoActual) {  
    case RED:  
      estadoActual = Estado.YELLOW;  
      haciaVerde    = true;  
      break;  

    case YELLOW:  
      if (haciaVerde) {  
        estadoActual = Estado.GREEN;  
      } else {  
        estadoActual = Estado.RED;  
      }  
      break;  

    case GREEN:  
      estadoActual = Estado.YELLOW;  
      haciaVerde    = false;  
      break;  
  }  

  ultimoCambio = millis();  
}  

void mostrarSemaforo() {  
  background(30);  

  fill(estadoActual == Estado.RED    ? color(255, 0, 0) : color(70));  
  ellipse(width/2, 100, 80, 80);  

  fill(estadoActual == Estado.YELLOW ? color(255,255, 0): color(70));  
  ellipse(width/2, 200, 80, 80);  

  fill(estadoActual == Estado.GREEN  ? color(0,255, 0) : color(70));  
  ellipse(width/2, 300, 80, 80);  
}
