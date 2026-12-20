# Registro de medidas y pruebas

Medir con calibre cuando sea posible. Registrar fotos con regla visible y revisar componentes que sobresalen del contorno nominal. Todas las cifras del CAD están en milímetros.

Las tres fotos de la AKAI usadas para la referencia visual se conservan fuera del repositorio. La vista superior define la distribución y el acabado negro; las vistas laterales muestran el perfil, pero la perspectiva y las zonas tapadas impiden derivar cotas exactas. El modelo visual sigue el volumen nominal de `config.scad` hasta medirlo con calibre.

| Medida | Valor actual | Estado / acción |
| --- | ---: | --- |
| AKAI ancho × profundidad × alto | 310 × 170 × 35 | aportado por el propietario; comprobar esquinas y patas |
| AKAI posiciones de patas y zonas que admiten apoyo | pendiente | definir contacto de la cuna |
| AKAI alto del borde fijo de la carcasa | 19 provisional | ajustar `akai_body_height` y `retainer_gap`; comprobar que los retenes no toquen teclas |
| AKAI USB-B y pedal: posición y espacio de cable | USB visible atrás a la derecha; cota pendiente | ajustar `akai_usb_x` y `akai_usb_width` y verificar curvatura del cable |
| Landingship ancho × profundidad | 115 × 85 | aportado por el propietario |
| GeekBox + Landingship con disipador y cable | 29 mm simulados desde el plano de bandeja | medir desde el apoyo, incluidos soportes y enchufes. En la primera fila de la placa hay 38,86 mm desde la bandeja hasta el plano de la cuna. Ajustar `stack_height` y las alturas del chasis |
| Landingship: esquinas, componentes y agujeros de montaje | pendiente | ajustar `landingship_tray` |
| Puertos de ambas placas: lado, centro y espacio de enchufe | pendiente | diseñar `io_blank` definitivo |
| Pantalla: modelo, marco, fijaciones y conexión | pendiente | sustituir `centre` |
| Dos parlantes [AS02808MR-R](https://puiaudio.com/file/specs-AS02808MR-R.pdf) de referencia | Ø28 × 5,6 mm, 8 Ω, 1 W nominal | Probar el aro, la junta, los terminales y el amplificador antes del montaje definitivo. |
| Power bank: modelo, tamaño, puertos y corriente disponible | pendiente | sustituir o ajustar `powerbank_tray` |
| Inserto M3 real: diámetro, longitud y prueba de ajuste | pendiente | calibrar `insert_bore` con cupón |

## Coordenadas de la revisión 0.4

Origen en la esquina frontal izquierda del chasis, sin patas. X hacia la derecha, Y hacia atrás y Z hacia arriba. Todas las medidas están en mm.

| Referencia | Cota de diseño | Comprobar con el equipo |
| --- | --- | --- |
| Cuna | 19 delante, 54 atrás, 11° | Labio de 2 × 3 y separación de 1,5 en la cuna. Verificar el recorrido de las teclas. |
| Bandeja electrónica | X 18 a 148, Y 120 a 220 | Confirmar huella, aislamiento y bridas. |
| Landingship | X 26 a 141, Y 134 a 219, cara inferior Z 9,2 | La fila de conectores posterior es ilustrativa. |
| Ventana izquierda | X 19 a 144, Z 7 a 41 | El extremo de la placa queda 5 mm hacia dentro. Medir cada ficha conectada. Los conectores del otro canto pueden requerir extensiones. |
| Salida auxiliar | X 175 a 295, Z 10 a 44 | La plantilla ciega se recorta antes de instalar. |
| Bandeja de cable | X 29 a 133, Y 33 a 99 | Tres calles y doce ranuras de brida. Probar curvaturas sin presionar la cuna. |
| Bandeja derecha | X 171 a 316, Y 32 a 147 | Quedan 19,02 mm sobre el piso de bandeja en su extremo anterior. Confirmar batería y cincha. |
| Luz | Cavidad 4,6, difusor 0,6, paso de 5 a Y 130 y Z 14 | Incluir adhesivo, conexiones y alivio de tensión en los 4 mm útiles. |
| Pantalla | Ventana 100 × 32. Tornillos a 112 × 30 entre centros | Medir el módulo y el espacio de desconexión antes de mecanizar la tapa. |

La altura disponible desde la cara superior de la bandeja al plano de cuna en Y = 134 es 38,86 mm. Con el supuesto de 29 mm, el margen calculado es 9,86 mm. La altura de 45,06 mm se mide desde la base del chasis. En el modelo no hay cables conectados. El resguardo de la AKAI deja el paso USB de X 235 a 277.

## Parlantes y placas

Los centros de audio están en (55, 202) y (269, 202). Desde la cara inferior de la rejilla, a Z = 79, quedan 7 mm de asiento, 2 de puente y una reserva de 3 para tuercas. La abertura de 46 × 32 da paso al puente de 44 mm y al aro de 31 mm de diámetro exterior. La posición del cable de la AKAI es provisional. Para comprobar la geometría, exportá `tools/check_audio.scad`. Si no hay interferencia con el marco, las placas, el chasis o el corredor de cable supuesto de 14 × 12 mm, solo aparece el cubo testigo de 1 mm. El ensayo no mide la curvatura de la ficha física.

Los laterales ahora tienen 2,4 mm totales, con marca de 0,6 mm incrustada. El ancho exterior con laterales es de 340,8 mm antes de la tornillería. La bandeja 01 usa 260 × 239,9 mm como máximo en planta.

## Secuencia de aceptación

1. **Encaje:** comprobar holgura del AKAI sin forzar teclas ni controles; apoyar sólo en zonas seguras de la base. Probar un retén lateral antes de imprimir ambos juegos completos.
2. **Electrónica:** confirmar altura libre, ventilación y acceso a todos los puertos con cables conectados.
3. **Mesa:** probar estabilidad, ángulo y deslizamiento con el peso real; añadir apoyos de TPU.
4. **Correa:** comprobar rigidez de las uniones centrales y los puntos M5 con carga estática controlada antes de usar el instrumento puesto.
5. **Publicación validada:** anotar medidas finales, componentes seleccionados y resultados de pruebas; entonces retirar la etiqueta de prototipo.
