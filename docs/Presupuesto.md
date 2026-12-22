# GeeKitar Megas 0.5  ·  Catálogo y presupuesto

**Argentina · 19 de diciembre de 2026 · pesos argentinos**  
Referencias de Mercado Libre Argentina consultadas en resultados indexados, algunos de meses anteriores. Cada artículo enlaza a su publicación. Verificá precio, variante, entrega e impuestos de importación en el carrito. Los subtotales no incluyen envíos, mano de obra, herramientas, energía, reimpresiones ni los pendientes de abajo.

[Calculadora local](../Presupuesto.html) · [Plano de montaje](../output/pdf/GeeKitar-Megas.pdf) · [Prueba del aro](../Placas-U1/00-Pruebas.3mf) · [Vista del audio](../Vistas-3D/audio.3mf)

## Qué comprar primero

Probaría el MIDI y el audio con los cables y monitores disponibles. Después imprimiría la bandeja 00. Para integrar audio, pediría al vendedor el espesor con terminales incluidos antes de cambiar los soportes. **Ningún parlante cotizado es un reemplazo directo validado.**

| Configuración de mesa | Subtotal ARS | Decisión |
|---|---:|---|
| Mesa con marca y conectividad | 183.689,02 | Para usar con auriculares o monitores que ya tengas. |
| Mesa con Noga externos | 190.864,02 | La primera prueba que haría. No requiere modificar el diseño. |
| Integrados LAB1 | 248.918,32 | Menor costo que los Uxcell. Hace falta adaptar el montaje. |
| Integrados Uxcell | 312.468,22 | Opción circular más cercana al plano. El paquete trae dos de repuesto. |
| Ensayo de baja potencia | 239.319,22 | Solo para probar. Requiere cambiar el aro y limitar la señal. |

Los cinco escenarios incluyen dos kilos de negro, un kilo de celeste, uno de rojo, herrajes cotizados, cable acodado y adaptador USB de sonido. Cada fila es una alternativa completa para los rubros cotizados. Si reutilizás los colores, el USB y la salida estéreo, **restá $62.429,42** a cada fila. Con esos elementos disponibles, la base cotizada queda en **$121.259,60**. Se consideran disponibles AKAI, GeekBox, Landingship, su fuente original y software de síntesis. El secuenciador queda separado.

## Conexiones

1. **Datos**. [AKAI MPK mini](https://support.akaipro.com/en/support/solutions/articles/69000876799-akai-pro-mpk-mini-series-how-to-play-pads-and-keys-at-the-same-time-in-any-daw) → USB-B a USB-A → puerto host de la GeekBox → sintetizador por software. Guiar por el acceso MIDI junto a la rejilla derecha. Dejar libre la ventana posterior izquierda de 125 × 34 mm.
2. **Audio**. Probar primero la salida analógica disponible o el adaptador USB con el sistema de la placa. De allí, conectar a monitores activos o a la entrada estéreo del [PAM8403](https://www.diodes.com/datasheet/download/PAM8403.pdf). En el segundo caso, usar un par independiente por canal, L+ y L−, R+ y R−. Mantener separados los retornos de los parlantes. Limitar la salida según la potencia admisible de cada parlante.
3. **Servicio**. Reservar la bandeja derecha para el amplificador aislado y la auxiliar trasera para la alimentación. Evitar compartir la alimentación del amplificador con la placa durante las pruebas. Separar cables de señal y potencia, dejar bucles y conectores desmontables. Confirmar temperatura y ausencia de roces.
4. **Referencia del plano**. [PUI AS02808MR-R](https://puiaudio.com/file/specs-AS02808MR-R.pdf), Ø28 × 5,6 mm, 8 Ω y 1 W. Sin precio local confirmado. El aro mide 7 mm de alto con juntas de 0,8 y 0,6 mm. Comprobar el encaje en una muestra y el paso del USB antes de imprimir la serie.

![Ubicación y montaje de los parlantes](renders/audio.png)

## Material por bandeja

Volumen cerrado de las mallas [3MF](../Placas-U1), multiplicado por una densidad asumida de 1,27 g/cm³ para PETG de 1,75 mm. [Cálculo reproducible](../tools/filamento.py). Es la masa geométrica a relleno completo, sin purga, soportes ni falda. El laminador determina la cantidad real según paredes, tapas y relleno. No multipliques toda la masa por el porcentaje de relleno.

| Bandeja | Contenido | g teóricos |
|---|---|---:|
| 00 | Pruebas, aparte | 26,68 |
| 01 | Macizas con marca | 96,63 |
| 01 | Caladas con marca, en lugar de macizas | 91,62 |
| 02 + 03 | Chasis | 542,76 |
| 04 + 05 | Cunas y marcos | 204,76 |
| 06 | Bandejas y refuerzos | 145,94 |
| 07 | Mesa | 113,69 |
| 07 | Correa, en lugar de mesa | 88,53 |
| 08 | Difusores para caladas | 9,04 |

- **Mesa maciza** · 1.103,78 g o 361,34 m. Negro 1.101,65 g, cian 1,170 g y rojo 0,956 g. El PETG incorporado costaría $22.067,14 a los precios de abajo. Comprar las cuatro bobinas cuesta $81.638,00.
- **Mesa calada con difusores** · 1.107,81 g o 362,66 m. Negro 1.097,90 g, cian 0,521 g, rojo 0,353 g y natural 9,04 g. Los LED y su fuente van aparte.
- **Reserva para la mesa maciza** · Con pruebas y un 10 % adicional, prever 1,25 kg en total antes de revisar la purga multicolor. Usar remanentes para los acentos o pintar las hendiduras de los STL si no hay colores disponibles.

## Catálogo de compra

### Estructura de mesa y fijaciones

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [PETG negro GST3D · 1 kg](https://www.mercadolibre.com.ar/filamento-petg-high-speed-gst3d-cosmos-1kg-175mm/up/MLAU3966663328) | 2 | 19.990,00 | 39.980,00 | Sustituye al grafito. Segunda bobina por margen y pruebas. |
| [Kit Boltwall M3 y M4 · 650 piezas](https://www.mercadolibre.com.ar/tornillos-electronica-650-piezas-m3--m4-tuercas-arandelas/up/MLAU173899702) | 1 | 37.999,05 | 37.999,05 | Confirmar 34 M3 comunes, 16 tuercas M3 y 4 juegos M4. Revisar largos y arandelas. |
| [M3 × 8 avellanados · 25 u.](https://www.mercadolibre.com.ar/tornillos-allen-cabeza-fresada-m3-x-8-mm-pack-x-25-unidades/up/MLAU178080491) | 1 | 16.054,05 | 16.054,05 | 8 para las cunas. Probar largo y avellanado en muestra. |
| [Insertos de latón M3 · 10 u.](https://www.mercadolibre.com.ar/inserto-de-bronce-m3-x-10-unidades-para-impresiones-3d/p/MLA2059256314) | 3 | 6.050,00 | 18.150,00 | 26 en uso. Ø5 × 5 mm en piloto de 4,2 mm provisional. Ensayar antes. |
| [Precintos de 100 × 2,5 mm · 100 u.](https://www.mercadolibre.com.ar/precintos-plasticos-siway-100mm-x-25mm-poliamida-negro-x100/p/MLA54205492) | 1 | 1.999,00 | 1.999,00 | Para las bandejas. Dejar holgura en las tapas. |
| [Topes de silicona Ø10 mm · 50 u.](https://www.mercadolibre.com.ar/topes-autoadhesivos-silicona-redonda-transparente-x50-10mm/p/MLA46824403) | 1 | 7.077,50 | 7.077,50 | Usar al menos 4. Verificar que sobresalgan más que las fijaciones inferiores. |

### Incrustaciones si comprás ambas bobinas

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [PETG celeste Printalot · 1 kg](https://www.mercadolibre.com.ar/filamento-para-impresoras-3d-petg-x-1kg-printalot-color-celeste/p/MLA24727095) | 1 | 24.700,00 | 24.700,00 | Aproximación al cian. Usar sobrantes si hay. |
| [PETG rojo 3N3 · 1 kg](https://www.mercadolibre.com.ar/filamento-petg-3n3-1kg-175mm-impresion-3d-color-rojo/p/MLA47261359) | 1 | 16.958,00 | 16.958,00 | Solo para incrustaciones. Probar adhesión entre marcas. |

### Conexión MIDI y salida de audio

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [USB 2.0 A–B acodado · 50 cm](https://www.mercadolibre.com.ar/cable-de-impresora-usb-20-tipo-a-macho-a-cable-de-escaner-b/up/MLAU5426684757?picker=true) | 1 | 16.575,27 | 16.575,27 | Datos MIDI. Verificar orientación del codo y paso por la tapa MIDI de 21 × 32 mm. |
| [Adaptador de audio USB Ditron · 3,5 mm](https://www.mercadolibre.com.ar/placa-de-sonido-externa-usb-ditron-71-para-pc-y-notebook/p/MLA29399488) | 1 | 4.196,15 | 4.196,15 | Solo si falta salida estéreo funcional. Probar reconocimiento y latencia en GeekBox. |

### Monitores externos

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [Noga NG-106 · par externo](https://www.mercadolibre.com.ar/parlantes-para-pc-notebook-netbook-audio-usb-mini-plug-noga-ng106-negro/p/MLA19160012) | 1 | 7.175,00 | 7.175,00 | Para pruebas en mesa. La ficha menciona USB y 220 V. Confirmar alimentación y entrada con el vendedor. |

### Amplificación y cableado para cualquier par interno

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [PAM8403 con volumen · 5 V](https://www.mercadolibre.com.ar/modulo-amplificador-de-audio-pam8403-2x3w-con-potenciometro/up/MLAU3478802586) | 1 | 4.199,00 | 4.199,00 | 30 × 20 × 14 mm. Reservar acceso a la perilla y aislar el módulo. |
| [Fuente 5 V / 2 A · 5,5 × 2,1 mm](https://www.mercadolibre.com.ar/fuente-alimentacion-sw-5v-2a-5521-cctv-seguridad-otros/up/MLAU281001081) | 1 | 7.998,00 | 7.998,00 | Dedicada al amplificador. Confirmar polaridad y regulación. |
| [Jack hembra DC de panel · 5 u.](https://www.mercadolibre.com.ar/conector-jack-plug-dc-chasis-hembra-55x21mm-pack-x-5/up/MLAU238330670) | 1 | 8.495,00 | 8.495,00 | Usar 1 de 5,5 × 2,1 mm en la salida auxiliar. Medir antes de perforar. |
| [Cable estéreo 3,5 mm · 1,45 m](https://www.mercadolibre.com.ar/cable-auxiliar-audio-35mm-a-35mm-estereo-plug-para-celular-miniplug-jack-macho-auto-parlante-auricular-pc-equipo-musica-sonido-conexion-reproductor-tablet-notebook-universal-aux-spica-mp3-portatil/p/MLA80161136) | 1 | 9.973,20 | 9.973,20 | Adaptar un extremo a L, R y masa de entrada. Verificar continuidad. |
| [JST RCY de dos vías · par con cable](https://www.mercadolibre.com.ar/conector-jst-rcy-2-pines-pitch-25mm-siliconado-10cm-par-mh/up/MLAU231818025) | 2 | 2.543,00 | 5.086,00 | Una desconexión por parlante. Rotular L y R. |
| [Bipolar 2 × 0,2 mm² · 5 m](https://www.mercadolibre.com.ar/cable-paralelo-bipolar-2x02mm-rojo-y-negro-cobre-x-5-mts/up/MLAU3337404543) | 1 | 4.999,00 | 4.999,00 | Para los dos ramales de parlante. |
| [Termocontraíble Ø3 mm · 1 m](https://www.mercadolibre.com.ar/tubo-termocontraible-blanco-3mm-por-metro/up/MLAU3377236268) | 1 | 3.990,00 | 3.990,00 | Aislar soldaduras. |
| [EVA adhesiva A4 · 10 hojas](https://articulo.mercadolibre.com.ar/MLA-1447508363-goma-eva-planchas-a4-adhesiva-color-lisas-x10-unidades-asb-_JM?searchVariation=184863862937) | 1 | 5.970,00 | 5.970,00 | Dos juntas y dos apoyos. Confirmar espesor y compresión antes de cortar. |

### Alternativas internas · elegir una

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [Uxcell Ø28 × 6 mm · 8 Ω, 1 W · 4 u.](https://www.mercadolibre.com.ar/parlantes-magneticos-internos-uxcell-1w-8-ohm-28mm--pack-4/up/MLAU180934696) | 1 | 78.069,00 | 78.069,00 | Usar 2. Adaptar el asiento a 7,4 mm si se mantienen ambas espumas. Comprobar terminales y tornillos. |
| [LAB1 35 × 25 mm · 8 Ω, 2 W](https://articulo.mercadolibre.com.ar/MLA-1546317358-parlante-altavoz-speaker-35mm-x-25mm-4ohm-3w-8ohm-2w-arduino-_JM) | 2 | 7.259,55 | 14.519,10 | Elegir variante 8 Ω. Entra en planta en la ventana de 46 × 32 mm. Rediseñar soporte y comprobar fondo. |
| [Mini Ø29 × 8 mm · 8 Ω, 0,25 W](https://www.mercadolibre.com.ar/mini-altavoz-speakres-8-ohm-025w-29mm-parlantes-juguetes/up/MLAU276666716) | 2 | 2.460,00 | 4.920,00 | Para ensayo a bajo nivel. Excede el aro de Ø28,8 mm. Requiere nuevo soporte y limitación de potencia. |

### Opcionales y reemplazos · fuera de los totales

| Publicación | Packs o unidades | Precio ARS | Parcial ARS | Uso |
|---|---:|---:|---:|---|
| [Noga USB A–B · 2 m](https://www.mercadolibre.com.ar/cable-usb-para-impresora-hp-samsung-xerox-canon-brother-a-b/up/MLAU3818261717) | 1 | 5.999,00 | 5.999,00 | Alternativa al acodado para probar por fuera. |
| [Hub USB Panacom HB-1270](https://www.mercadolibre.com.ar/hub-usb-panacom-hb-1270-4-puertos-hi-speed/p/MLA24731434) | 1 | 4.750,00 | 4.750,00 | Solo si faltan puertos. No aporta alimentación adicional. |
| [PETG natural traslúcido · 1 kg](https://www.mercadolibre.com.ar/filamento-para-impresoras-3d-petg-x-1kg-printalot-color-natural-traslucido/p/MLA24727098) | 1 | 23.465,00 | 23.465,00 | Para dos difusores de la variante calada. Probar con un remanente. |
| [Tira RGB USB con control · 5 m](https://www.mercadolibre.com.ar/tira-luz-led-rgb-conexion-usb-5m-con-control-gamer-tv-pc/up/MLAU4175977037) | 2 | 19.250,00 | 38.500,00 | Referencia para dos zonas independientes. Confirmar corte, control separado y espesor total menor a 4 mm. Fuente adicional pendiente. |

## Pendientes antes de comprar

- Ocho tornillos para plástico de 2,5 × 6 mm para las placas. Para los dos puentes internos, cuatro M2,5 × 15 con cuatro tuercas. Sin precio verificado para las medidas exactas. Confirmar largos de los M3 y M4 con las piezas impresas.
- Revisar aislantes y fijaciones de la Landingship, alivio de tensión, estaño y sujeción del amplificador. La plantilla de puertos requiere recorte. Verificar que la GeekBox reconozca el audio USB y entregue MIDI al software.
- Luz, pantalla, batería y correa son opcionales. Medir corriente y espacio reales antes de comprar. La tapa de pantalla deja 100 × 32 mm. La correa requiere pruebas de carga.

