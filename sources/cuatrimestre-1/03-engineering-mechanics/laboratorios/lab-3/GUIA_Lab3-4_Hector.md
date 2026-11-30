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

**Ejes y ángulos.** y hacia arriba, origen en P1, θ medido desde la vertical hacia abajo (fig. 3.1). Con los pivotes medidos:
θ1 = atan2(x_P2 − x_P1, −(y_P2 − y_P1)), θ2 = atan2(x_P3 − x_P2, −(y_P3 − y_P2)), y después `unwrap` (si una barra da la vuelta, θ salta de π a −π).

**Centros de masas.** Los pivotes están centrados en la barra, así que R = L/2 (diapositiva 5) y G es el punto medio de cada par de pivotes: G1 = (P1+P2)/2, G2 = (P2+P3)/2.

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

**Energía (diapositiva 13).** T_i = ½ I_i θ̇i² + ½ m_i |v_Gi|², V_i = m_i g y_Gi. Lo importante de la diapositiva 14 ("Is this result correct?"): **la energía de cada barra no se conserva, la total sí** (≈1e-9 J de deriva numérica). La fuerza en P2 hace trabajo sobre una barra y el mismo con signo contrario sobre la otra. Esto es la discusión que quieren, en dos o tres frases.

**Por qué el experimento no conserva energía.** Rozamiento en los ejes y aire (E baja con el tiempo), y además derivar datos con ruido amplifica el ruido (las velocidades salen picudas). Hay que separar las dos cosas: la tendencia que baja es física, los picos son de la derivada.

**Derivadas de datos (diapositivas 17-18).** Diferencias centradas (error ∝ Δt²) en el interior, `gradient(theta, dt)` hace exactamente eso. Una frase explicando por qué centradas y no hacia delante.

**Errores a discutir en la comparación**, solo los que se puedan defender con nuestros datos: condición inicial (un error de ~1° o una θ̇0 que no es cero), rozamiento en los pivotes (el modelo no tiene), inercia aproximada (agujeros, ejes, marcadores), escala en píxeles y perspectiva (cámara no paralela al plano), ruido del tracking, frame rate variable del móvil. Al ser caótico, las curvas se separan tras pocos segundos aunque el modelo sea bueno: hay que dar el instante aproximado en que se separan y comparar en serio solo antes de él.

**Extra (ε = 1e-10).** Ojo: si la tolerancia del integrador es mayor que ε, la diferencia que se ve es error numérico y no la perturbación. Usar `AbsTol` y `RelTol` muy por debajo de 1e-10 o decirlo en una frase al discutir. Esperado: a 45° el movimiento es casi regular y la diferencia crece despacio; a 135° crece de forma explosiva y la predicción deja de valer a los pocos segundos. Gráfica de |Δθ| en escala logarítmica.

**Erratas de la normativa (si se citan, decirlo en una línea):** el apartado 3.4.3 cita "3.20" y "3.21", que no existen (son 3.7 y 3.10). Las diapositivas escriben "Lab Session 4" en el pie de la sesión 3.

## 4. El tracker y el preprocesado: qué se queda y qué sale

`video_preproc.m` usa `getrect` e `input` → **no puede ir en `main_exp.m`**. Se ejecuta una vez a mano para recortar el vídeo; el vídeo recortado y el resultado de la calibración (`pivot_pos.mat`) van en la carpeta de código como datos.

Revisar antes de usarlo:
- `imrotate(croppedFrame, 180)` está "if needed". Si nuestro móvil grabó derecho, **quitarlo**; si no, el péndulo sale boca abajo y θ queda desfasado π.
- Recortar desde el instante de la suelta, así θ̇(0) ≈ 0 y la condición inicial es limpia. Si no se puede, θ̇(0) por diferencia hacia delante en el primer fotograma, y decirlo.
- Guardar el recorte en un formato que no haga el zip enorme (`'MPEG-4'` si cabe; comprobar antes que el tracker sigue detectando los tres colores).

`Track_Video_DoublePendulum_v2.m`, dentro de `main_exp.m`:
- **Se queda:** lectura del vídeo, `colourScore`, `smoothScore`, `detectMarker`, el bucle de tracking (blue fijo, red y green en el anillo), relleno con `pchip`, origen en la mediana del azul, escala por la distancia azul-rojo, Savitzky-Golay.
- **Sale:** `flag.get_RF` y `get_ReferenceFrame` (usa `ginput`: se carga `pivot_pos.mat`), la animación con `pause`, `savevideo`, `LastFrame`, `ntsteps`, `PivotColors`, `Center`, la línea `clear frame vr ...`, `markerName` si ya no se imprime.
- **Opcional pero útil y barato:** imprimir media y desviación de L1 y L2 medidos (sale de dos líneas). Sirve como prueba de calidad del tracking en una frase del informe. La figura de "status" no.
- Necesita Image Processing Toolbox (`imgaussfilt`, `bwconncomp`, `regionprops`); decirlo en el README.

## 5. Reglas de código (heredadas de Labs 1 y 2, aprobadas por el usuario)

- Nivel "código de alumno" como `lab-2/Lab2_Hector/main.m`: script lineal, bucles `for`, `subplot`, colores `'b'`/`'r'`/`'k'`, comentarios cortos. Sin structs de opciones, sin cells, sin funciones de dibujo propias, sin wrappers.
- Funciones locales solo las necesarias: `main_num.m` → `diffeq(t,X,...)` (ecs. 3.14-3.16, estado columna `X = [θ1; θ2; θ̇1; θ̇2]`, como en la diapositiva 10). `main_exp.m` → las tres del tracker. Nada más.
- Las ecuaciones del código son **las mismas, con los mismos símbolos**, que las del informe (en el Lab 1 hubo grupos suspendidos por incoherencia). Si en el informe se llama `R1`, en el código también.
- Cabecera con `set(groot, ...)` del Script 6 (12 pt, LaTeX, `defaultLegendBox off`).
- **Todo número del informe sale por `fprintf`** con los mismos decimales: I1, I2, θ1(0), θ2(0), θ̇(0), escala px/m, longitudes medidas, deriva de energía, instante de separación, etc.
- Los datos medidos (escala, condiciones iniciales) que necesita `main_num.m` los guarda `main_exp.m` en un `.mat`, pero `main_num.m` tiene que correr solo: el `.mat` va en el zip.
- Verificación antes de entregar: carpeta limpia, `matlab -batch "main_exp"` y `"main_num"` con código de salida 0 y sin warnings; comparar las figuras con las del PDF.

## 6. Reglas de figuras

- Solo lo que piden las tareas. Lista prevista (ajustar al vídeo, ~8 figuras para caber en 10 páginas):
  1. Esquema/fotograma con los marcadores (experimental setup).
  2. Exp: θ1, θ2 frente a t.
  3. Exp: trayectorias de P2, P3, G1, G2 en Oxy.
  4. Exp: T, V, E de cada barra y total.
  5. Num: θ1, θ2 frente a t + retratos de fase θ̇i–θi.
  6. Num: energías por barra y total, con **zoom de E_total − E0** (como la diapositiva 14: a escala de julios la línea sale plana y no se ve nada).
  7. Exp contra num: θ1, θ2 y trayectorias, con **zoom a los primeros segundos** si la separación hace ilegible el resto.
  8. Extra: |Δθ| en escala log para 45° y 135°.
- **Zooms solo cuando hacen falta**: cuando a escala completa no se ve lo que el texto comenta (bandas sólidas, derivas de 1e-9). Nunca por adornar.
- Tamaño de impresión: `figure('Units','centimeters','Position',[2 2 17 h])`, fuente 12 pt, `exportgraphics(gcf,'Fig_k.png','Resolution',600)`. No EPS/PDF (MATLAB R2026b en batch pinta las muestras de la leyenda en negro).
- Magnitud y unidades en todos los ejes (`'$t$ [s]'`, `'$\theta_1$ [rad]'`, `'$E$ [J]'`). Un panel por magnitud si difieren en órdenes de magnitud. Escala log para errores de rango amplio.
- Experimental con marcadores o línea fina, numérico con línea continua; mismo color para la misma barra en todo el informe.

## 7. Reglas de redacción (voz de Héctor, Lab 2 como modelo)

**Cómo suena el Lab 2** (copiar el tono, no las frases):
- Frases cortas que afirman, seguidas de una más larga que explica el porqué. Ejemplo real: "This is resonance, since each push arrives in phase with the natural swing."
- Conectores propios: "Knowing that", "Plugging ... we get", "By the equation obtained, it can be deduced", "As observed in", "With this, we can conclude", "So", "This explains why".
- "We" de vez en cuando ("we took the bead at rest..."), lo demás en tercera persona.
- Números concretos en el texto, con unidades, y un porqué físico sencillo al lado.
- Comprobaciones dichas de pasada: "As a check, ... equals ... within 2e-16 m".
- Admitir decisiones y límites: "Neither the statement nor the problem sheet gives initial conditions, so we took ...".

**Nivel de estudiante de 2º, no de físico:**
- Sí: chaotic, sensitive to initial conditions, friction in the pivots, noise, central differences, phase portrait, energy exchange between the bars.
- No: Lyapunov exponent, Hamiltonian, symplectic, ergodic, attractor, "deterministic chaos" más de una vez, jerga de procesado de señal (salvo nombrar Savitzky-Golay porque está en el código).
- Explicar las cosas con lo que se ve en la figura, no con teoría que no está en el curso.

**Ritmo:** mezclar frases de 6-10 palabras con otras de 25-35. Párrafos de longitud desigual. Alguna frase que empiece por "So" o "This". No todos los párrafos acaban en resumen.

**Prohibido (humanizer, Tier 1 y 2):**
- Inflado: crucial, pivotal, key, vital, testament, landscape, intricate, interplay, underscore, highlight (verbo), showcase, delve, robust, seamless, comprehensive, notably, additionally, furthermore, moreover.
- Copulas evitadas: "serves as", "stands as", "represents", "plays a role" → "is", "has".
- Coletillas en -ing: "..., highlighting the...", "..., ensuring that...", "..., reflecting...".
- "Not only ... but also", "It's not just X, it's Y", reglas de tres forzadas, sinónimos rotando para lo mismo (si es "bar", siempre "bar"; no "limb/link/arm" alternando).
- Rellenos: "In order to", "It is important to note that", "Due to the fact that", "It is worth mentioning".
- Anuncios: "In this section we will explore", "Let us now analyze".
- Cierres genéricos: "This lab has been a great opportunity", "In conclusion, the results are very promising".
- Hedging en cadena: "could potentially suggest that it might".
- Guiones largos (—) y negritas en el texto del informe. Comillas rectas.
- Encabezados: solo la primera palabra en mayúscula.

**Pasada final obligatoria:** preguntarse "¿qué hace que esto suene a IA?", contestar en 2-3 puntos y reescribir solo eso. No inventar fallos si ya suena humano. Mantener los pequeños errores de inglés propios si el equipo los escribió (decisión del grupo de Ismael en el Lab 1).

## 8. Formato del informe

- Plantilla LaTeX del Lab 2 (`lab-2/Lab2_Hector/latex_source/human.tex`): portada, índice solo en su página, cabecera "Lab 3-4 -- Group LA", `cleveref`, `siunitx`, figuras `[!htb]` al 0.9 del ancho, leyendas cortas.
- 10 páginas con portada. Si no cabe: recortar texto antes que figuras, y no repetir en el texto lo que dice la leyenda.
- Kinematics y EoM: no copiar las diapositivas enteras. Escribir posiciones, velocidades y energía (lo que usamos), y citar (3.14)-(3.16) de la normativa para θ̈ en vez de transcribirlas, o transcribirlas una vez si sobra sitio.
- Cada tarea de la sección 2 se contesta en el informe, en el orden de la normativa, y nada más.

## 9. Prompt para cuando llegue el vídeo

> Usa esta guía: `sources/cuatrimestre-1/03-engineering-mechanics/laboratorios/lab-3/GUIA_Lab3-4_Hector.md`. Te adjunto nuestro vídeo `<ruta>`. Configuración asignada: barra 1 de l1=___ mm, barra 2 de l2=___ mm (Tabla 1). Grupo LA: Aimar Álvarez Iglesias, Héctor González Rodríguez, Santiago Hernández Bejarano. Fecha de la sesión: ___.
>
> 1. Prepara el vídeo con la lógica de `video_preproc.m` (quita el giro de 180° si no hace falta; empieza en la suelta, ≥20 s). Calibra una vez los pivotes y guarda `pivot_pos.mat`. Enséñame el primer fotograma con los tres pivotes marcados antes de seguir.
> 2. Escribe `main_exp.m` y `main_num.m` según las secciones 3 a 6: solo lo que piden las tareas, nivel del `main.m` del Lab 2, mismas ecuaciones y símbolos que el informe, todo número por `fprintf`, `ode23s`, figuras a 17 cm y 600 dpi, zooms solo donde a escala completa no se ve lo que se comenta. Ejecútalos en una carpeta limpia y enséñame la salida de consola y las figuras.
> 3. Escribe el informe en LaTeX con la plantilla del Lab 2 y la voz de la sección 7 (inglés, estudiante de 2º, frases de longitudes distintas, conectores del Lab 2, ninguna palabra de la lista prohibida). Cada número del texto tiene que coincidir con la consola. Después pasa `/humanizer` sobre la prosa (no sobre ecuaciones, tablas ni código) y hazme la pregunta de la pasada final.
> 4. Checklist: ≤10 páginas, cada tarea contestada, nombres de archivos según la normativa, los dos scripts corren solos sin warnings, figuras del PDF = figuras del código. Prepara el zip `Group_LA_Alvarez_Gonzalez_Hernandez.zip` y no lo subas.

## 10. Checklist antes de entregar

1. `main_exp.m` y `main_num.m` corren en una carpeta limpia, sin entrada del usuario, sin warnings y sin el código del profesor.
2. Cada número del PDF está en la consola con los mismos decimales.
3. I1, I2 coinciden con la tabla de control de la sección 3.
4. E_total numérica constante (deriva impresa); se explica por qué las de cada barra no lo son.
5. Experimento: se distingue la caída por rozamiento del ruido de la derivada.
6. Comparación: instante de separación dicho, y fuentes de error que se apoyan en nuestros datos.
7. Extra: tolerancias por debajo de ε o la limitación dicha.
8. ≤10 páginas, portada con los tres nombres, figuras legibles, nada que no pida la normativa.
9. Pasada humanizer hecha y la pregunta final contestada.
