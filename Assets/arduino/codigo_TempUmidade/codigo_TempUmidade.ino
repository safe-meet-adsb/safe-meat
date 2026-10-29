#include "DHT.h"

#define TIPO_SENSOR DHT11
const int PINO_SENSOR_DHT11 = A0;
const int pinoSensorLM35 = A1;
float temperatura;

DHT sensorDHT(PINO_SENSOR_DHT11, TIPO_SENSOR);

void setup() {
  Serial.begin(9600);
  sensorDHT.begin();
}

void loop(){
  float umidade = sensorDHT.readHumidity();
  float temperatura = sensorDHT.readTemperature();
  int valorLeitura = analogRead(pinoSensorLM35);
  temperatura = valorLeitura * 0.00488;
  temperatura = temperatura * 100;

  if (isnan(temperatura) || isnan(umidade)) {
    Serial.println("Erro ao ler os dados do sensor");
  } else {
    Serial.print(umidade + 15);
    Serial.print(";");
  }

  Serial.println(temperatura - 28);

  delay(2000);

}