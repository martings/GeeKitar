# GeeKitar 0.4 · Megas

**[Inspeccionar el conjunto 3MF](Vistas-3D/assembly.3mf) · [Abrir el presupuesto](docs/Presupuesto.md) · [Descargar el proyecto completo](https://github.com/martings/GeeKitar/archive/refs/heads/main.zip)**

Para modificar el diseño, descomprimí todo el ZIP y abrí [geekitar.scad](geekitar.scad) en OpenSCAD. Para comparar compras, abrí [Presupuesto.html](Presupuesto.html) en el navegador desde la carpeta descargada. Los precios están en ARS. Las vistas armadas sirven para revisar el conjunto. Para imprimir, usá las [bandejas planas](Placas-U1) o los [STL individuales](STL).

Carcasa modular para la AKAI MPK mini mk3 y la GeekBox con Landingship. Las dos caras laterales toman el perfil en cuña de la cuna. El cian queda a la izquierda y el rojo a la derecha, vistos desde las teclas.

![Conjunto con lateral cian](docs/renders/assembly.png)

[Plano de piezas y montaje](output/pdf/GeeKitar-Megas.pdf) · [Lado rojo](docs/renders/red.png) · [Despiece](docs/renders/exploded.png) · [Interior](docs/renders/interior.png) · [Puertos](docs/renders/rear.png) · [Tapas desmontadas](docs/renders/service.png)

## Abrir y configurar

Abrí `geekitar.scad` en OpenSCAD. Usá `part="assembly"` para la mesa y `"assembly_strap"` para la correa. `"service"` levanta las tres placas superiores, `"interior"` muestra las bandejas, `"exploded"` separa el conjunto y `"skins"` compara los laterales. `"akai"` y `"geekbox"` son referencias visuales. Las vistas 3MF son para inspección.

La planta del chasis es de 324 × 224 mm. Con soportes y placas laterales alcanza 340,8 mm de ancho sin tornillos. El apoyo delantero baja de 40 a 19 mm y el trasero sigue en 54 mm. El ángulo es 11°. La AKAI nominal mide 310 × 170 × 35 mm. Quedan 1,5 mm desde el labio delantero hasta la carcasa, medidos sobre la cuna. Los retenes deben tocar únicamente el borde fijo. Comprobá su posición con el cupón antes de imprimir los costados.

## Placas planas para la U1

![Placa plana con laterales y audio](docs/renders/flat.png)

Los archivos de `Placas-U1` del ZIP contienen geometría en milímetros. Abrí un 3MF por vez y elegí el perfil de tu impresora y filamentos en el laminador. Los archivos de `Vistas-3D` conservan la posición de montaje.

| Bandeja | Contenido |
| --- | --- |
| 00 | Cupones de calibración y un juego de prueba del aro y puente de parlante |
| 01-Macizas **o** 01-Caladas | Dos laterales, dos rejillas, tapa central, dos aros y dos puentes. Elegí una sola bandeja. |
| 02 y 03 | Mitades del chasis |
| 04 y 05 | Cunas y marcos posteriores con las torretas hacia arriba |
| 06 | Tres bandejas y dos refuerzos de unión |
| 07-Mesa **o** 07-Correa | Un par de soportes laterales |
| 08 | Dos difusores translúcidos para la opción calada |

En la 01, asigná los tres cuerpos a grafito, cian y rojo. Conservá su posición relativa. Si el laminador combina los colores, importá juntos los tres STL de la carpeta del mismo nombre como **un objeto de tres partes**. Evitá centrar o apoyar por separado las incrustaciones. El grafito nace en Z = 0, el cian y el rojo empiezan en Z = 1,8 en los costados y en Z = 2,4 en las tapas. La cara superior queda al ras. Reservá sitio para la torre de purga al laminar. Si hace falta dividí la tanda conservando juntos los colores de cada pieza. Los STL individuales de la carpeta de piezas dejan la marca grabada para pintar a mano.

## Parlantes desmontables

![Parlante izquierdo abierto y derecho armado](docs/renders/audio.png)

Una rejilla a cada lado de la pantalla, dirigida hacia arriba. Los centros están a X = 55 y 269, Y = 202, separados 214 mm. La referencia mecánica es el [PUI Audio AS02808MR-R](https://puiaudio.com/file/specs-AS02808MR-R.pdf), Ø28 × 5,6 mm, 8 Ω y 1 W nominal por unidad. El amplificador y la alimentación quedan por definir. La referencia del parlante en el CAD no se imprime.

1. Probá la bandeja 00. El aro abierto tiene Ø28,8 interior y 7 de alto. La ventana del marco mide 46 × 32. Comprobá la salida de los terminales, el diámetro y el juego antes de imprimir el par.
2. Por debajo de cada rejilla colocá una junta anular blanda sobre el borde metálico (Ø27,8 exterior, Ø25,6 interior, 0,8 mm comprimida). Orientá el cono hacia arriba y el corte del aro hacia atrás. Dejá libre la membrana.
3. Apoyá una almohadilla de 0,6 mm comprimida en el centro del imán. Sujetá el puente con dos M2,5 × 15 pasantes y tuercas por detrás. Comprobá la longitud real y el apriete sobre el aro. Usá cuatro M3 por tapa para fijarla al marco.
4. Sacá cada par de cables por la muesca, bajalo hacia la bandeja interior y dejá un conector y un bucle de servicio por canal. Mantené el USB de la AKAI por debajo del soporte derecho. Antes de cerrar, verificá el giro de la ficha real, que no haya vibración y que el cono no roce.

Para inspeccionar el montaje seleccioná `part="audio"`. `flat` y `flat_led` muestran la bandeja de color. Con `show_speakers=false` se ven las tapas ciegas. `brand_cover=false` muestra una tapa central lisa.

## Paneles intercambiables

![Arriba con color al ras y abajo con luz simulada](docs/renders/skins.png)

- **Macizos**. Imprimí `skin_left` y `skin_right` con el dorso plano abajo. Las pistas y letras están incrustadas 0,6 mm. Las ranuras inferiores ventilan en ambas variantes.
- **Calados**. Activá `led_panels=true`. Imprimí `led_left` y `led_right` en lugar de los anteriores. Solo las letras llevan color incrustado. Sumá dos unidades de `diffuser` en material translúcido de 0,6 mm y volteá una para el lado opuesto. La iluminación de las vistas es simulada.
- Cada placa se desmonta con cuatro tornillos para plástico de 2,5 × 6 mm en pilotos de 2,1 mm. Probá el diámetro con el material real. El rebaje de 4,6 mm deja 4 mm detrás del difusor. Presentá módulos LED planos que entren incluyendo adhesivo y soldaduras. Sujetá el difusor con cinta fina en zonas opacas. Pasá los conductores por el orificio de 5 mm antes de atornillar y dejá accesible la desconexión. Probá la disipación con el lateral cerrado. Los LED y su alimentación quedan por elegir.
- `show_skins=false` muestra el soporte estructural. `show_diffuser=false` deja a la vista las aberturas. `marca` cambia el texto en [OpenDyslexic Bold](cyberwatch/tron/OpenDyslexic-Bold.otf), con [licencia SIL OFL](cyberwatch/tron/OFL-OpenDyslexic.txt).

## Montaje y servicio

1. Imprimí primero `insert_coupon`, `retainer_coupon` y un refuerzo de costura. Usá PETG como punto de partida, 0,2 mm de capa y cuatro perímetros. Revisá soportes bajo los puentes traseros y las pestañas. Las tapas se imprimen con el dorso hacia la cama y los marcos traseros con los alojamientos de insertos hacia arriba.
2. Uní `shell_left` y `shell_right` con `seam_joiner` delante y `seam_rear` atrás. Los agujeros de ambos refuerzos tienen separaciones diferentes. Fijá las bandejas al piso antes de colocar el teclado.
3. Instalá la Landingship en `landingship_tray`, atrás a la izquierda, con la fila USB hacia el exterior. Aislá la electrónica. La cara de los conectores ilustrativos queda a 5 mm del exterior, frente a la ventana de 125 × 34 mm. La salida derecha queda libre para cables y conexiones auxiliares. `io_blank` es una plantilla para recortar.
4. Ordená el sobrante en `cable_tray`, adelante a la izquierda, usando las ranuras de bridas. Reservá `powerbank_tray` para batería o accesorios. Separá alimentación y señal. Llevá el USB de la AKAI por la abertura trasera derecha y pasá los ramales al otro lado por debajo del puente. Dejá un bucle de servicio para levantar la pantalla y desconectar las luces. Mantené libres el disipador, los postes y las rejillas.
5. Fijá las dos cunas con M3 avellanados y los dos marcos traseros con M3. Cada tapa superior utiliza cuatro M3 desde arriba sobre insertos fijos. `centre` cubre una ventana útil de 100 × 32 mm. La futura pantalla requiere un adaptador según su placa, fondo y conector. Las dos rejillas reemplazan a las tapas ciegas `speaker_blank` sobre aberturas de 46 × 32 mm.
6. Apoyá la AKAI y montá los dos laterales con M4. El par para correa reemplaza al par de mesa. Las cuatro posiciones M5 son provisionales. Antes de usar una correa hace falta verificar la retención y ensayar la estructura con carga. El secuenciador conserva una base independiente en la propuesta de vivo del plano.

## Regenerar

`python tools/check_parts.py --output dist/parts` genera los STL y comprueba el límite de 260 mm por eje. Después, `python tools/print_plates.py` genera las bandejas 3MF y los grupos de color en `dist/Placas-U1`. El plano indica las cantidades. [Registro dimensional](docs/measurements.md). La prueba geométrica no confirma la tolerancia de impresión ni el encaje del hardware real.

Diseño mecánico [CERN-OHL-S-2.0](LICENSE). AKAI y GeekBox son marcas de sus titulares.
