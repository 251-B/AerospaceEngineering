# Guía y prompt: Lab 3-4, Compound Double Pendulum (grupo LA, Héctor)

Un solo informe para las dos sesiones (Sesión 1 experimental, Sesión 2 numérica). Esta guía junta lo que pide la normativa, lo que aprendimos en los Labs 1 y 2 (Héctor e Ismael) y las reglas de humanizer. La sección 9 es el prompt listo para pegar cuando llegue el vídeo.

Fuentes leídas:
- `general-instructions/mechanics_labs.pdf`, cap. 3 (pp. 19-25): tareas, modelo, entregables.
- `material_profesor/Lab_3-4_notes.pdf` (diapositivas, 21 pp.), `Track_Video_DoublePendulum_v2.m`, `video_preproc.m`.
- `lab-2/Lab2_Hector/` (`main.m`, `latex_source/human.tex`, README): el informe más humano, nuestra referencia de voz y de código.
- `lab-1/Lab1-Ismael/HANDOVER_Lab1_to_Lab2.md`: registro de errores y checklist del Lab 1 (10/10).
- Skill `humanizer` (basada en *Wikipedia: Signs of AI writing*), reglas en inglés y en español.

---

## 1. Qué hay que entregar (normativa, p. 24)

- `Group_LA_Alvarez_Gonzalez_Hernandez.zip` con:
  - `Report_LA_Alvarez_Gonzalez_Hernandez.pdf`, **máximo 10 páginas** (portada incluida), nombres completos de los tres en la portada.
  - `code_LA_Alvarez_Gonzalez_Hernandez/` con **`main_exp.m`** (todo lo experimental) y **`main_num.m`** (todo lo numérico). Pueden ir más `.m` y `.mat`.
- Los dos scripts corren **por separado, sin ninguna entrada del usuario** (nada de `ginput`, `input`, `getrect`).
- **El código del profesor no puede ser necesario.** El tracker tiene que estar dentro de nuestro código, recortado a lo que usamos.
- Estructura del informe (diapositiva 19): Introduction, Methodology (experimental setup, theoretical model, numerical implementation), Results and discussion, Conclusion. "Un plot sin comentario no vale nada": cada figura se comenta a su lado.

## 2. Las tareas, una por una (que no falte ninguna, que no sobre nada)

**Sesión 1 (experimental)**
1. Montaje y grabación: configuración asignada (Tabla 1), ≥20 s, ≥60 fps, se ven los tres marcadores.
2. Condición inicial: θ1 y θ2 a partir del primer fotograma.
3. Momento de inercia I1,G e I2,G **contando las puntas redondeadas**.
4. Post-proceso: posiciones de los pivotes → θ1(t), θ2(t) → posiciones de G1 y G2. (El filtrado es opcional, "advanced students").
5. Discusión: velocidad de G1 y G2 a partir de los datos, energías cinética, potencial y total. ¿Se conserva?

**Sesión 2 (numérica)**
1. Función con θ̈1, θ̈2 de las ecs. (3.14)-(3.16); integrar con **`ode23s`** (la normativa lo exige; las diapositivas enseñan `ode45` solo como ejemplo). Condiciones iniciales de la Sesión 1.
2. θ1, θ2 frente a t, **retratos de fase**, trayectorias de G y de los pivotes.
3. Energía de cada barra y total frente a t; comprobar conservación y comentar las desviaciones.
4. Comparar experimento y modelo: θ1, θ2 frente a t y trayectorias de pivotes y G. Discrepancias y fuentes de error.
5. Extra: θ1(0)=θ2(0)=θ0, θ̇=0, con θ0=45° frente a 45°+ε y 135° frente a 135°+ε, ε=1e-10 rad. Predictibilidad.

## 3. Física que hay que tener clara (análisis propio)

**Ejes y ángulos.** y hacia arriba, origen en P1 = (0, 0) fijo, θ medido desde la vertical hacia abajo (fig. 3.1). Con los pivotes medidos:
θ1 = atan2(x_P2, −y_P2), θ2 = atan2(x_P3 − x_P2, −(y_P3 − y_P2)), y después `unwrap` (si una barra da la vuelta, θ salta de π a −π). En el modelo, P2 = (L1 sinθ1, −L1 cosθ1) y P3 = P2 + (L2 sinθ2, −L2 cosθ2).

**Centros de masas.** Los pivotes están centrados en la barra, así que R = L/2 (diapositiva 5) y G es el punto medio de cada par de pivotes: G1 = P2/2, G2 = (P2+P3)/2.

**Inercia con puntas redondeadas.** Barra = rectángulo (l−w)×w + dos semicírculos de radio r = w/2 (juntos, un disco). Densidad uniforme: la masa se reparte por áreas. Con a = (l−w)/2 y d = 4r/(3π) (centroide del semicírculo):
- rectángulo: m_rect((l−w)² + w²)/12
- cada semicírculo: m_h(r²/2 + a² + 2ad)

Error típico que hay que evitar: sumar m_h·a² al momento respecto al centro del borde plano. Steiner solo vale desde el centroide; sale un término cruzado 2ad. Valores de control (calculados aquí, el código los tiene que imprimir):

| l | L | m | I_G correcto | sin el término 2ad | barra delgada ml²/12 |
|---|---|---|---|---|---|
| 350 mm | 297 mm | 560 g | 5.502e-3 kg m² | 5.296e-3 | 5.717e-3 |
| 300 mm | 247 mm | 480 g | 3.458e-3 | 3.286e-3 | 3.600e-3 |
| 250 mm | 197 mm | 400 g | 2.000e-3 | 1.861e-3 | 2.083e-3 |

El espesor t no entra en I_z. Se desprecian los agujeros de los ejes y los rodamientos (decirlo en una frase como hipótesis).

**Energía (diapositiva 13).** T_i = ½ I_i θ̇i² + ½ m_i |v_Gi|², V_i = m_i g y_Gi. Lo importante de la diapositiva 14 ("Is this result correct?"): **la energía de cada barra no se conserva, la total sí**, salvo una deriva numérica pequeña. El ≈1e-9 J de la diapositiva sale de `ode45`; con `ode23s` la deriva es mayor (del orden de 1e-6 a 1e-4 J según la tolerancia), así que no fijar un número objetivo: imprimir la deriva máxima que salga y compararla con la energía total. La fuerza en P2 hace trabajo sobre una barra y el mismo con signo contrario sobre la otra; la reacción en P1 no hace trabajo porque P1 no se mueve. Esto es la discusión que quieren, en dos o tres frases.

**Por qué el experimento no conserva energía.** Rozamiento en los ejes y aire (E baja con el tiempo), y además derivar datos con ruido amplifica el ruido (las velocidades salen picudas). Hay que separar las dos cosas: la tendencia que baja es física, los picos son de la derivada.

**Derivadas de datos (diapositivas 17-18).** Diferencias centradas (error ∝ Δt²) en el interior: `gradient(theta, t)` (con el vector de tiempos, no con un `dt` fijo) hace exactamente eso. Una frase explicando por qué centradas y no hacia delante. Velocidad de G1 y G2 (tarea S1.5): un solo método, el mismo en el código y en el informe. Recomendado, por ser el más directo: `gradient(xG1, t)` y `gradient(yG1, t)` (igual para G2) sobre las posiciones de G medidas. `gradient` solo va en `main_exp.m`: en `main_num.m` las velocidades de G salen de θ y θ̇ de la integración, con las ecs. (3.4)-(3.5). Derivar siempre amplifica el ruido, y suavizar mucho rebaja los picos de velocidad: dejar la ventana Savitzky-Golay del tracker en 7 fotogramas (≈0,1 s a 60 fps) y decirlo en una frase, sin tocarla para "mejorar" la energía.

**Qué esperar del rozamiento.** En péndulos de laboratorio parecidos la pérdida la domina el rozamiento seco de los rodamientos, no el aire. Para el informe basta con decir lo que se ve: la energía total baja durante todo el vídeo, también cuando las barras ya se mueven despacio, y eso apunta al rozamiento en los pivotes. Sin modelos de rozamiento: la normativa no los pide.

**Errores a discutir en la comparación**, solo los que se puedan defender con nuestros datos: condición inicial (un error de ~1° o una θ̇0 que no es cero), rozamiento en los pivotes (el modelo no tiene), inercia aproximada (agujeros, ejes, marcadores), escala en píxeles y perspectiva (cámara no paralela al plano), ruido del tracking, frame rate variable del móvil. Al ser caótico, las curvas se separan tras pocos segundos aunque el modelo sea bueno: hay que dar el instante aproximado en que se separan y comparar en serio solo antes de él.

**Simulación principal.** Integrar sobre `t_exp` con `RelTol = 1e-8`, `AbsTol = 1e-10` (si tarda demasiado, `1e-7` y `1e-9`), nunca con las tolerancias por defecto, y decirlas en el informe.

**Extra (ε = 1e-10).** Pasar a las dos llamadas de `ode23s` el mismo vector de tiempos fijo, `t = 0:0.005:20`, porque con `[0 T]` cada integración da pasos distintos y no se pueden restar. Integrar 20 s, porque a 135° la separación (|Δθ| > 1 rad) tarda entre unos 5 y 10 s según las barras (dos cálculos independientes al escribir esta guía dieron números distintos dentro de ese rango, así que no hay un valor objetivo: vale el de nuestra gráfica). Tolerancias `RelTol = 1e-8`, `AbsTol = 1e-10`: `ode23s` es de orden bajo y no puede bajar su error por debajo de ε en un tiempo razonable (`RelTol = 1e-12` pide del orden de un millón de pasos). Sin más integraciones de convergencia en `main_num.m`. En el informe, una frase: las tolerancias son mayores que ε, así que el instante exacto de separación se puede mover un segundo o así, pero el contraste entre 45° y 135° se mantiene. Esperado: a 45° la diferencia se queda pequeña; a 135° crece deprisa y llega al tamaño del ángulo en unos segundos. En el informe se dice con palabras de alumno ("the difference grows about ten times every ... s until it is as large as the angle itself"), con los números de nuestra gráfica. Gráfica de |Δθ1| y |Δθ2| en escala logarítmica para 45° y 135°.

**Por qué `ode23s`.** Para un problema no rígido como este lo normal sería `ode45`; `ode23s` está pensado para problemas rígidos. Lo usamos porque la normativa lo exige; en el informe basta con una frase y con la deriva de energía impresa como prueba de que la integración es buena.

**Erratas de la normativa (si se citan, decirlo en una línea):** el apartado 3.4.3 cita las ecs. (3.20) y (3.21), que son las del anexo 3.6 (caso φ ≠ 0); para nuestro caso φ = 0 las que valen son (3.7) y (3.10). Las diapositivas escriben "Lab Session 4" en el pie de la sesión 3.

## 4. El tracker y el preprocesado: qué se queda y qué sale

`video_preproc.m` usa `getrect` e `input` → **no puede ir en `main_exp.m`**. Se ejecuta una vez a mano para recortar el vídeo; el vídeo recortado y el resultado de la calibración (`pivot_pos.mat`) van en la carpeta de código como datos.

Revisar antes de usarlo:
- `imrotate(croppedFrame, 180)` está "if needed". Si nuestro móvil grabó derecho, **quitarlo**; si no, el péndulo sale boca abajo y θ queda desfasado π.
- Recortar desde el instante de la suelta, así θ̇(0) ≈ 0 y la condición inicial es limpia. Si no se puede, θ̇(0) por diferencia hacia delante en el primer fotograma, y decirlo.
- Guardar el recorte en un formato que no haga el zip enorme (`'MPEG-4'` como `video_crop.mp4` si cabe, cambiando también la extensión y el nombre en `main_exp.m`; comprobar antes que el tracker sigue detectando los tres colores).
- En el tracker, construir el vector de tiempos **después** del bucle de lectura, con el número de fotogramas leídos de verdad (`t = (0:nF-1)'/frameRate`). Con MP4, `hasFrame` puede leer más fotogramas que `v.NumFrames`, y recortar un vector hecho con `NumFrames` da error.
- Condición inicial: θ1(0) y θ2(0) del primer fotograma ya en ejes físicos (y hacia arriba), **después** del relleno con `fillmissing`/`pchip` y **antes** del suavizado Savitzky-Golay, que deforma los extremos. Si el vídeo empieza en la suelta, θ̇(0) = 0; si empieza ya en movimiento, θ̇(0) del `gradient` de la curva suavizada en el primer punto, y decirlo.
- **Frame rate real.** Los móviles graban a veces con frame rate variable y el modo cámara lenta puede escribir mal el dato en el archivo. `video_preproc.m` reescribe el vídeo a `FrameRate` fijo, así que los tiempos reales se pierden. Antes de recortar, leer en el original `v.CurrentTime` justo **antes** de cada `readFrame` (después ya apunta al fotograma siguiente) y mirar si `diff` de esos tiempos es constante (a mano, una vez). Si no lo es, guardar ese vector en el `.mat` empezando en 0 y usarlo como `t` en `main_exp.m`, recortado a `min(nF, numel(t))`.

`Track_Video_DoublePendulum_v2.m`, dentro de `main_exp.m`:
- **Se queda:** lectura del vídeo, `colourScore`, `smoothScore`, `detectMarker`, el bucle de tracking (blue fijo, red y green en el anillo), relleno con `pchip`, origen en la mediana del azul, escala por la distancia azul-rojo, Savitzky-Golay.
- **Sale:** `flag.get_RF` y `get_ReferenceFrame` (usa `ginput`: se carga `pivot_pos.mat`, que tiene que traer `PivotPix`, `RefScore` y `Resolution`, porque el bucle los usa), la animación con `pause`, `savevideo`, `LastFrame`, `ntsteps`, la línea `clear frame vr ...`, `markerName` si ya no se imprime.
- **Cambiar antes de nada:** `Lp1` y `Lp2` vienen los dos a 0.297 m; poner los L de nuestra configuración (Tabla 1) y llamarlos `L1` y `L2`, como en el informe. Si se quedan mal, la escala y el anillo de búsqueda del rojo y el verde salen mal.
- El código que se queda del tracker (incluido su `arrayfun`) se deja como está: las reglas de estilo de la sección 5 son para lo que escribamos nosotros.
- **La línea 126-127** imprime la diferencia entre escala clicada y escala medida en tanto por ciento. Cambiarla por las dos escalas en px/m, sin porcentaje (el código del alumno no lleva porcentajes salvo que el informe los use).
- **Opcional pero útil y barato:** imprimir media y desviación de L1 y L2 medidos (sale de dos líneas). Cuidado al contarlo: la escala se saca de la distancia azul-rojo dividida por `Lp1`, así que la media de L1 sale igual a L1 por construcción y no prueba nada. Lo que sí sirve: la desviación de L1 (cuánto tiembla el tracking) y la media de L2, que es una medida independiente. La figura de "status" no.
- Necesita Image Processing Toolbox (`imgaussfilt`, `bwconncomp`, `regionprops`); decirlo en una línea de comentario al principio de `main_exp.m` (no hace falta README).

## 5. Reglas de código (heredadas de Labs 1 y 2, aprobadas por el usuario)

- Nivel "código de alumno" como `lab-2/Lab2_Hector/main.m`: script lineal, bucles `for`, `subplot`, colores `'b'`/`'r'`/`'k'`, comentarios cortos. Sin structs de opciones, sin cells, sin funciones de dibujo propias, sin wrappers.
- Funciones locales solo las necesarias: `main_num.m` → `diffeq(t,X,...)` (ecs. 3.14-3.16, estado columna `X = [θ1; θ2; θ̇1; θ̇2]`, como en la diapositiva 10). `main_exp.m` → las tres del tracker. Nada más.
- Las ecuaciones del código son **las mismas, con los mismos símbolos**, que las del informe (en el Lab 1 hubo grupos suspendidos por incoherencia). Si en el informe se llama `R1`, en el código también.
- Cabecera con `set(groot, ...)` del Script 6 (12 pt, LaTeX, `defaultLegendBox off`).
- Nombres de variables y comentarios de alumno: `theta1`, `omega1`, `xG1`, `E_tot`, `% energy of bar 1`. Nada de `resTrk`, `thrFrac` o comentarios de procesado de señal en lo que escribamos nosotros; lo que se quede del tracker se puede dejar como está, con un comentario de una línea que diga qué hace.
- **Comentarios `%` cortos y normales**, como los escribe un alumno: de 2 a 8 palabras, en inglés llano, solo donde ayudan (`% initial conditions`, `% energy of bar 1`, `% central differences`). Nada de cabeceras con líneas de `=` o `-`, bloques de explicación, frases completas que repiten lo que hace la línea, guiones largos, emojis ni palabras de la lista prohibida de la sección 7 ("robust", "ensure", "comprehensive", "leverage"...). Secciones con `%%` y un título de dos o tres palabras.
- **Nada raro en el código**: solo funciones básicas que se ven en clase (`zeros`, `for`, `plot`, `subplot`, `gradient`, `atan2`, `unwrap`, `ode23s`, `odeset`, `fprintf`, `save`, `load`, `exportgraphics`), más las que ya trae el tracker. Sin `arrayfun`, `cellfun`, funciones anónimas encadenadas, `try/catch`, `inputParser`, `validateattributes`, clases, tablas ni `tiledlayout` si `subplot` vale.
- Pocos porcentajes: errores y diferencias en su unidad (rad, m, J). Un porcentaje solo si el texto lo usa (por ejemplo, la energía perdida en todo el vídeo).
- **Todo número del informe sale por `fprintf`** con los mismos decimales: I1, I2, θ1(0), θ2(0), θ̇(0), escala px/m, longitudes medidas, deriva de energía, instante de separación, etc.
- `main_exp.m` guarda en `exp_data.mat` todo lo que necesita `main_num.m`: condiciones iniciales, `t_exp`, `theta1_exp`, `theta2_exp` y las posiciones medidas de P2, P3, G1 y G2 (la comparación de la tarea S2.4 está en `main_num.m`). En la carpeta de código del zip van `exp_data.mat`, `pivot_pos.mat` y el vídeo recortado. Orden de prueba: `main_exp.m` primero, en una carpeta limpia con el vídeo recortado y `pivot_pos.mat`; después, en una sesión nueva de MATLAB, `main_num.m` solo, con `exp_data.mat`.
- Las structs y cells que ya trae el tracker (`trk`, `referenceFrame`) se quedan como están; `odeset` también vale (el Lab 2 lo usa). La regla de "sin structs ni cells" es para lo que escribamos nosotros.
- Verificación antes de entregar: carpeta limpia, `matlab -batch "main_exp"` y `"main_num"` con código de salida 0 y sin warnings; comparar las figuras con las del PDF.

## 6. Reglas de figuras

- Solo lo que piden las tareas. Lista prevista (ajustar al vídeo, ~7 figuras para caber en 10 páginas):
  1. Fotograma con los marcadores (experimental setup).
  2. Exp: θ1, θ2 frente a t y trayectorias de P2, P3, G1, G2 en Oxy.
  3. Exp: T, V y E del sistema en un panel (lo que pide S1.5).
  4. Num: θ1, θ2 frente a t y retratos de fase θ̇i–θi. Solo en el retrato, θ llevado a [−π, π] con `atan2(sin(theta), cos(theta))` (sin `wrapToPi`) y dibujado con puntos o con `NaN` en los saltos, para que no salgan rayas de lado a lado. Las gráficas frente a t van sin envolver, igual en todas las figuras.
  5. Num: energías por barra y total, con **zoom de E_total − E0** (como la diapositiva 14: a escala de julios la línea sale plana y no se ve nada).
  6. Exp contra num: θ1, θ2 y trayectorias (aquí van las trayectorias numéricas), con **zoom a los primeros segundos** si la separación hace ilegible el resto.
  7. Extra: |Δθ1| y |Δθ2| en escala log para 45° y 135°.
- **Zooms solo cuando hacen falta**: cuando a escala completa no se ve lo que el texto comenta (bandas sólidas, derivas de 1e-9). Nunca por adornar.
- Tamaño de impresión: `figure('Units','centimeters','Position',[2 2 17 h])`, fuente 12 pt, `exportgraphics(gcf,'Fig_k.png','Resolution',600)`. No EPS/PDF (MATLAB R2026b en batch pinta las muestras de la leyenda en negro).
- Magnitud y unidades en todos los ejes (`'$t$ [s]'`, `'$\theta_1$ [rad]'`, `'$E$ [J]'`). Un panel por magnitud si difieren en órdenes de magnitud. Escala log para errores de rango amplio.
- Experimental con marcadores o línea fina, numérico con línea continua; mismo color para la misma barra en todo el informe.

## 7. Reglas de redacción (voz de Héctor, Lab 2 como modelo)

**Cómo suena el Lab 2** (copiar el tono, no las frases):
- Frases cortas que afirman, seguidas de una más larga que explica el porqué. Ejemplo real: "This is resonance, since each push arrives in phase with the natural swing."
- Conectores propios: "Knowing that", "Plugging ... we get", "By the equation obtained, it can be deduced", "As observed in", "With this, we can conclude", "So", "This explains why".
- "We" pocas veces ("we took the bead at rest..."), lo demás en forma impersonal (la normativa la prefiere).

**Reglas de la normativa (p. 12; si se incumplen, un 0):** nada de contracciones ("don't", "it's") ni coloquialismos; nunca primera persona del singular ("I"); nada de adverbios vagos como "very" o "much". Comillas de LaTeX ``...''.
- Números concretos en el texto, con unidades, y un porqué físico sencillo al lado.
- Comprobaciones dichas de pasada: "As a check, ... equals ... within 2e-16 m".
- Admitir decisiones y límites: "Neither the statement nor the problem sheet gives initial conditions, so we took ...".

**Nivel de estudiante de 2º, no de físico:**
- Sí: chaotic, sensitive to initial conditions, friction in the pivots, noise, central differences, phase portrait, energy exchange between the bars.
- No: Lyapunov exponent, Hamiltonian, symplectic, ergodic, attractor, "deterministic chaos" más de una vez, jerga de procesado de señal (salvo nombrar Savitzky-Golay porque está en el código).
- Explicar las cosas con lo que se ve en la figura, no con teoría que no está en el curso.

**Simple no es lo mismo que pobre.** Los detectores marcan como IA el texto muy predecible, y simplificar el vocabulario sin más lo hace más predecible. Lo que suena humano es lo concreto: lo que vimos en el vídeo, nuestros números, una decisión que tomamos y por qué. Palabras sencillas, sí; frases todas iguales, no.

**Sin fuentes externas.** El informe no cita, nombra ni insinúa artículos, webs, documentación ni "otros estudios": solo la normativa y las diapositivas. Las ideas de la sección 11 se cuentan como observaciones nuestras sobre nuestras figuras.

**Errores bien contados:** nunca "human error" ni "bad equipment" a secas. Nombrar la fuente de error más grande, decir cómo se ve en nuestra figura y cómo se reduciría. Cada figura con número, leyenda y comentada en el texto.

**Ritmo:** mezclar frases de 6-10 palabras con otras de 25-35. Párrafos de longitud desigual. Alguna frase que empiece por "So" o "This". No todos los párrafos acaban en resumen.

**Prohibido (humanizer, Tier 1 y 2):**
- Inflado: crucial, pivotal, key, vital, testament, landscape, intricate, interplay, underscore, highlight (verbo), showcase, delve, robust, seamless, comprehensive, notably, additionally, furthermore, moreover.
- Las palabras con más exceso en textos científicos desde 2023: delves, underscores, showcasing, potential, findings, crucial, insights, enhancing, exhibited, particularly, within, across. "Within" y "across" se pueden usar cuando son la palabra normal ("within 1e-9 J"), pero no como relleno.
- Copulas evitadas: "serves as", "stands as", "represents", "plays a role" → "is", "has".
- Coletillas en -ing: "..., highlighting the...", "..., ensuring that...", "..., reflecting...".
- "Not only ... but also", "It's not just X, it's Y", reglas de tres forzadas, sinónimos rotando para lo mismo (si es "bar", siempre "bar"; no "limb/link/arm" alternando).
- Rellenos: "In order to", "It is important to note that", "Due to the fact that", "It is worth mentioning".
- Anuncios: "In this section we will explore", "Let us now analyze".
- Cierres genéricos: "This lab has been a great opportunity", "In conclusion, the results are very promising".
- Hedging en cadena: "could potentially suggest that it might".
- Guiones largos (—) y negritas en el texto del informe.
- Encabezados: solo la primera palabra en mayúscula.

**Pasada final obligatoria:** preguntarse "¿qué hace que esto suene a IA?", contestar en 2-3 puntos y reescribir solo eso. No inventar fallos si ya suena humano. `/humanizer` se puede pasar sobre la prosa, pero no puede meter contracciones ni tocar el LaTeX (ecuaciones, `\cite`, `\cref`, comillas).

## 8. Formato del informe

- Plantilla LaTeX del Lab 2 (`lab-2/Lab2_Hector/latex_source/human.tex`): portada, **sin índice** (quitar `\tableofcontents`, ahorra una página), sin `\textbf` en el cuerpo aunque la plantilla lo traiga, cabecera "Lab 3-4 -- Group LA", `cleveref`, `siunitx`, figuras `[!htb]` al 0.9 del ancho, leyendas cortas.
- Bibliografía: solo dos entradas, la normativa (`mechanics_labs.pdf`) y las diapositivas (`Lab_3-4_notes.pdf`). Quitar los `\bibitem` `notes`, `problems` y `matlab` de la plantilla y todos sus `\cite`.
- 10 páginas con portada. Si no cabe: recortar texto antes que figuras, y no repetir en el texto lo que dice la leyenda.
- Kinematics y EoM: no copiar las diapositivas enteras. Escribir posiciones, velocidades y energía (lo que usamos), y citar (3.14)-(3.16) de la normativa para θ̈ en vez de transcribirlas, o transcribirlas una vez si sobra sitio.
- Cada tarea de la sección 2 se contesta en el informe, en el orden de la normativa, y nada más.

## 9. Prompt para cuando llegue el vídeo

> Usa esta guía: `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-3/GUIA_Lab3-4_Hector.md`. Te adjunto nuestro vídeo `<ruta>`. Configuración asignada: barra 1 de l1=___ mm, barra 2 de l2=___ mm (Tabla 1). Grupo LA: Aimar Álvarez Iglesias, Héctor González Rodríguez, Santiago Hernández Bejarano. Fecha de la sesión: ___.
>
> 1. Antes de calibrar nada, pon las longitudes del tracker (`Lp1`, `Lp2`, que pasan a llamarse `L1`, `L2`) con los L de nuestra configuración (Tabla 1): la calibración y el anillo de búsqueda dependen de ellos. Comprueba en el vídeo original si el frame rate es constante (sección 4). Prepara el vídeo con la lógica de `video_preproc.m` (quita el giro de 180° si no hace falta; empieza en la suelta, ≥20 s). Para el recorte y los pivotes, guarda unos fotogramas como imagen y elige el recorte y la posición de los tres pivotes a partir de ellos, sin ventanas de `getrect` ni `ginput`; si no se puede, dime qué tengo que marcar a mano una vez. Guarda `pivot_pos.mat` con la struct `referenceFrame` (`PivotPix`, `RefScore`, `Resolution`). Enséñame el primer fotograma con los tres pivotes marcados antes de seguir.
> 2. Lee primero `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-2/Lab2_Hector/main.m` para el nivel y el estilo. Escribe `main_exp.m` y `main_num.m` según las secciones 3 a 6: solo lo que piden las tareas, mismas ecuaciones y símbolos que el informe, nombres de variables de alumno, comentarios `%` cortos, solo funciones básicas, pocos porcentajes, todo número por `fprintf`, `ode23s` con las tolerancias de la sección 3, figuras a 17 cm y 600 dpi, zooms solo donde a escala completa no se ve lo que se comenta. Ejecuta primero `main_exp.m` en una carpeta limpia con el vídeo recortado y `pivot_pos.mat`, y después `main_num.m` solo en una sesión nueva de MATLAB; enséñame las dos consolas y todas las figuras.
> 3. Lee `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-2/Lab2_Hector/latex_source/human.tex` como referencia de voz y de plantilla (el tono, no sus frases ni sus conectores uno detrás de otro). Escribe el informe en LaTeX en inglés según las secciones 7 y 8: estudiante de 2º, frases de longitudes distintas, lo que vimos y decidimos nosotros, ninguna palabra de la lista prohibida, ninguna referencia externa (solo normativa y diapositivas; la sección 11 no se menciona ni se insinúa). Después pasa `/humanizer` sobre la prosa (no sobre ecuaciones, tablas ni código) y hazme la pregunta de la pasada final. Tras el último retoque, vuelve a cotejar cada número y cada símbolo del texto con la consola y con los dos `.m`.
> 4. Checklist: ≤10 páginas, cada tarea contestada, nombres de archivos según la normativa, los dos scripts corren solos sin warnings, figuras del PDF = figuras del código, ninguna contracción ni "I" ni "very"/"much". Prepara el zip `Group_LA_Alvarez_Gonzalez_Hernandez.zip` con solo el PDF del informe y la carpeta de código (sin scripts del profesor, sin el vídeo original, sin archivos temporales de LaTeX) y no lo subas.

## 10. Checklist antes de entregar

1. `main_exp.m` y `main_num.m` corren en una carpeta limpia, sin entrada del usuario, sin warnings y sin el código del profesor.
2. Cada número del PDF está en la consola con los mismos decimales.
3. I1, I2 coinciden con la tabla de control de la sección 3.
4. E_total numérica constante (deriva impresa); se explica por qué las de cada barra no lo son.
5. Experimento: se distingue la caída por rozamiento del ruido de la derivada.
6. Comparación: instante de separación dicho, y fuentes de error que se apoyan en nuestros datos.
7. Extra: mismo vector de tiempos `0:0.005:20` en las dos integraciones, tolerancias dichas en el informe y la frase de que el instante exacto de separación se puede mover, pero no el contraste 45°/135°.
8. ≤10 páginas, portada con los tres nombres, figuras legibles, nada que no pida la normativa.
9. Pasada humanizer hecha y la pregunta final contestada.

## 11. Fuentes externas consultadas (2026-11-30)

Solo para quien use esta guía. **Nunca se citan, se nombran ni se insinúan en el informe ni en el código** (nada de "previous studies", "literature shows", "it is known that", "as reported"). El informe solo cita la normativa y las diapositivas del curso. Lo que sale de aquí se cuenta como algo que vimos o comprobamos nosotros, con nuestros datos.
- Shinbrot, Grebogi, Wisdom y Yorke, "Chaos in a double pendulum", *Am. J. Phys.* 60(6), 491 (1992), doi:10.1119/1.16860: crecimiento medido de la incertidumbre ~7.5 s⁻¹. Es otro aparato: no usar ni comparar sus números.
- Kobak et al., *Science Advances* (2025), doi:10.1126/sciadv.adt3813 (arXiv 2406.07016): palabras en exceso en textos escritos con LLM.
- Liang et al., "GPT detectors are biased against non-native English writers", *Patterns* (2023), arXiv 2304.02819.
- van Breugel, Kutz y Brunton, "Numerical differentiation of noisy data", arXiv 2009.01911.
- MathWorks, "Choose an ODE solver" y página de `ode23s`.
- Vernier TIL 3081 y arXiv 2107.00987: frame rate variable en vídeo de móvil.
- "Low-cost double pendulum for high-quality data collection with open-source video tracking and analysis" (2020, ResearchGate 346897358): reparto de pérdidas por rozamiento.
- Guías de informes de laboratorio de física: Columbia (Lab Writing Guide), UCSB (lab assignment guidelines), Hamilton (Anatomy of a Lab Report).
