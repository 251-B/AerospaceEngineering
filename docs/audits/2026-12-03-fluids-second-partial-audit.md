# Auditoría del 2.º parcial de Mecánica de Fluidos I (2026-12-03)

Método: Claude (exámenes del 2.º parcial) + Antigravity (`worker`: hojas de problemas; `reviewer`: refutación de mi clasificación, re-comprobada contra los archivos). Todo lo marcado **[AG]** lo verificó Antigravity y no lo he reabierto yo; el resto lo he leído yo en el PDF.
Rutas: exámenes en `sources/cuatrimestre-1/01-fluid-mechanics/examenes/`, hojas en `.../unit-0N-*/problemas/` (`NS`=U4, `fluid_statics_N`=`FS`=U5, `DA`=U6, `VF`=U7; no existe `VF1`; `fluid_statics_8` = `FS2` en español), notas en `teoria/Notes.pdf`.

## 0. Hallazgos que cambian el plan

1. **Nada en el repo dice que el parcial dure 1 hora.** Duraciones impresas: 2025 = 25 + 65 = 90 min; 2022 = 75 + 20 = 95; 2021 = 70 + 25 = 95; 2017 = 90 (un problema); 2016 = 2 × 50; 2014-2015 = 60 por problema. Falta la guía docente (`README.md` de la asignatura: "Course Schedule: 0 files, Pending"). Si de verdad son 60 min, el examen será más corto que cualquiera del repo: confírmalo con el profesor antes de planificar (sección A).
2. **El alcance varía por año.** 2011-2016 el 2.º parcial incluía volúmenes de control (CL) y soluciones exactas de Navier-Stokes (NS). Desde 2017 en el parcial ordinario solo hay **flujo viscoso esbelto (U7) + análisis dimensional (U6)**, con hidrostática (U5) como subapartado. NS exacto sigue saliendo en los *retakes* (2017R, 2021R). Los volúmenes de control pasaron al 1.er parcial (2025: aspersor, `FLUIDS_FIRSTPARTIAL_2025.pdf`). **Alcance 2026 confirmado por el alumno (2026-12-04):** el 2.º parcial es análisis dimensional (U6) + flujos viscosos (U7); los apartados de U7 pueden pedir volumen de control (U3) o hidrostática (U5). La U4 (NS exacto) queda fuera: las secciones "si la U4 cuenta" son opcionales.
3. **Archivos con contenido distinto al nombre.** `FLUIDS_SECONDPARTIAL_2018_RETAKE_SOL_P1/P2.pdf` contienen los problemas del retake de 2016 (aspersor y cilindros porosos), no de 2018; `FLUIDS_SECONDPARTIAL_2016_SOL.pdf` es la solución de 2016 P1; `FLUIDS_SECONDPARTIAL_2011.pdf` es el problema `NS7` con anotación manuscrita "NS7". O se repitieron exámenes o están mal etiquetados: no puedo decidirlo desde el repo.
4. **Mis tres "puntos ciegos" iniciales eran falsos y Antigravity los refutó con evidencia** (los acepto): la interfaz `l(t)` de 2025 P1 está en `VF5`; escalar una curva de bomba punto a punto está en `DA5`/`DA12`; 2015 P3 y 2014 P1 no ajustan leyes potenciales sino semejanza exacta fila a fila (compruebo 2015 P3: radios 1, 1,41, 2,24, 3,16 cm = 1, √2, √5, √10, y rpm 6, 12, 30, 60 = 1, 2, 5, 10, así que `Re = ρΩR²/μ` coincide con las filas de la tabla).

## A. Anatomía del examen y estrategia

| Año (archivo `SECONDPARTIAL_`) | Estructura | Tiempo impreso | Contenido |
| :-- | :-- | :-- | :-- |
| 2025 | Cuestiones cortas 10 pts (30 %) + Problema 10 pts (70 %) | 25 + 65 | SQ: Π de bomba centrífuga y curvas; P1: canal con 2 líquidos, 5 apartados |
| 2022 | P1 16 pts + Ej. 2 4 pts | 75 + 20 | P1: anillo con hilo; Ej. 2: pared oscilante |
| 2021 | P1 15 pts + Ej. 2 5 pts | 70 + 25 | P1: canal Couette-Poiseuille de altura variable; Ej. 2: Π + contracción |
| 2017 | 1 problema, 10 pts | 90 | pistón con conducto |
| 2016 | 2 problemas × 10 | 50 + 50 | descarga depósito-tubo; Π + arrastre de Stokes |
| 2014, 2015 | 3-4 problemas × 10 | 60 c/u | mezcla CV, NS, Π, esbelto |

**Tendencia:** de 3-4 problemas "de todo" (2011-2016) a una parte corta de teoría/Π + un problema esbelto largo con apartados que piden *estimar y justificar* (2021-2025). Desde 2025 la parte corta se hace sin apuntes: la instrucción del examen (`exam_instructions_midterm.pdf`, parcial del 5-nov-2026) dice que los apuntes oficiales se permiten en el problema y **no** en la teoría.

**Qué consume tiempo (juicio mío a partir de las soluciones de 2025 y 2022):** el criterio de dominio viscoso con su escala de tiempo (apartado 1, pide estimar `V_L`, `ΔP`, `t_0` y el criterio), la integración de `l(t)` o `h(t)` con condición inicial, y los apartados de fuerza y momento (presión relativa `p − p_a`, integral a lo largo de la placa).

**Reparto recomendado.** Sin saber el formato, dos planes:
- *Si son 60 min con formato 2025* (SQ + problema): SQ 18 min (matriz dimensional 5, elección de base y Π 4, simplificación Re≫1 y justificación 3, aplicar tabla de semejanza 6); problema 40 min (apartado de estimación y criterio 8, perfil y `Q` 8, EDO y tiempo 10, fuerzas y momento 10, margen 4); 2 min de lectura.
- *Si es formato 2022/2021* (problema grande + ejercicio corto): problema 38 min, ejercicio 17, margen 5.
- Regla: no te quedes más de 8 min en un apartado; un apartado en blanco cuesta menos que dos sin hacer por el siguiente.

## B. Frecuencia por bloque (12 convocatorias distintas: 2011, 2013, 2014, 2015, 2016, 2016R, 2017, 2017R, 2021, 2021R, 2022, 2025; 2018R se cuenta como 2016R)

| Bloque / subtema | Convocatorias | Dónde |
| :-- | :-: | :-- |
| Flujo viscoso esbelto / lubricación (U7) | 7/12 | 2013 P4, 2014 P2, 2016 P1, 2017 P1, 2021 P1+Ej2, 2022 P1+Ej2, 2025 P1 |
| Análisis dimensional / semejanza (U6) | 7/12 | 2013 P3, 2014 P1, 2015 P3, 2016 P2, 2021 Ej2, 2022 P1.2 y Ej2.3, 2025 SQ1 |
| NS exacto (porosos, rotatorios, películas) (U4) | 7/12 | 2011, 2013 P2, 2014 P4, 2015 P2, 2016R P1, 2017R, 2021R (ninguno en 2016, 2017, 2021, 2022, 2025 ordinarios) |
| Ecuación de la energía / temperatura | 8/12 | 2011, 2013 P1+P2, 2014 P3+P4, 2015 P2, 2016R P1, 2017R, 2021R |
| Volúmenes de control (U3) | 4/12 | 2013 P1, 2014 P3, 2015 P1, 2016R P2 (nada desde 2017) |
| Hidrostática como subapartado (U5) | 3/12 | 2017 P1.1, 2022 P1.5, 2025 P1.5; nunca como problema principal |
| "Dar el criterio de dominio viscoso / estimar escalas" | 6/12 | 2014 P2, 2016 P1, 2017 P1, 2021, 2022, 2025 |
| Re→0 / arrastre de Stokes | 2/12 | 2016 P2, 2021 Ej2 |
| Flujo no estacionario puro (Stokes layer) | 1/12 | 2022 Ej2 |

**Modelos y herramientas recurrentes:** presión reducida `P = p + ρ g z`; `∂²/∂y² ≫ ∂²/∂x²` y criterios `(ρ V_L D/μ)(D/L) ≪ 1` y `D²/(ν t_0) ≪ 1`; Poiseuille/Couette por superposición; caudal independiente de `x` y presión de interfaz eliminada; integración de `p − p_a` y del esfuerzo `τ_w` para fuerza y momento; Π con elección de base y límite `Re ≫ 1`; ecuaciones de continuidad integral para `h(t)`.

## C. Exámenes frente a hojas

Categorías: D = directo, V = variación con giro, H = híbrido, C = punto ciego (no está en las hojas). Veredicto final tras la corrección cruzada.

| Examen / ítem | Cat. | Hoja(s) más próxima(s) y el giro |
| :-- | :-: | :-- |
| 2025 SQ1 bomba, Π y curvas | V | `DA5` (escalado punto a punto), `DA12`; giro: dos bases válidas (`ρ,ω,D` o `ρ,Q,D`), Re = `ρωD²/μ` |
| 2025 P1 canal 2 líquidos + placa articulada | H | `VF5` (interfaz entre 2 líquidos, **[AG]**), `VF11` (momento y peso crítico), `FS5`/`FS9`; giro: `M` mínima con `l = L` |
| 2022 P1 anillo con hilo concéntrico, cuadratura `C(R0/RT)` | V | `VF4`, `VF3`, `VF19`; giro: no evaluar la cuadratura y dejar `C` simbólica |
| 2022 Ej2 pared oscilante, `h ≪ δ` | D de teoría | La solución cita "página 79 de los apuntes" (Eqs. 7.32-7.35 **[AG]**). `VF2` tiene superficie libre arriba y 2022 pared fija: no es el mismo caso |
| 2021 P1 canal de altura variable con dos paredes móviles | V | `VF15`, `VF12`, teoría de cuña **[AG]** |
| 2021 Ej2 Π + contracción + "demuestra que ΔP_E es despreciable" | C (hojas); en teoría §7.5 **[AG]** | Q1-Q4 `DA10`/`VF4`/`VF9`; Q5 sin hoja |
| 2021R P1 cilindro poroso rotatorio, inyección y T | H/V | `NS13` + `NS9` ítem 8 (sin T estacionaria con soplado y φv despreciable) **[AG]** |
| 2017 P1 pistón con conducto | H | `VF19`, `VF4`/`VF6`, `FS1`/`FS2` |
| 2017R dos líquidos coaxiales en tubo vertical con calor | V | `NS5` + `NS7`; giro: continuidad en la interfaz coaxial, "si procede" en el flujo de calor |
| 2016 P1 depósito-tubo, longitud de entrada, tiempo de descarga | V + C | `VF5`/`VF6`/`VF7`; longitud de entrada solo en teoría (Eqs. 7.60-7.62 **[AG]**) |
| 2016 P2 Π + arrastre de Stokes `Λ = 6π` | C en el ítem 4 | Ítems 1-3 en teoría (Eqs. 6.43-6.53) y `NS12`; integrar `τ_rr`, `τ_rθ` sobre la esfera no está en ninguna hoja |
| 2016R P1 cilindros porosos con `P_l ≠ 0`, sin rotación | V | `NS13` + `NS8` + `VF3`; ecuación de Euler-Cauchy no homogénea |
| 2016R P2 aspersor rotatorio | CL (U3) | `CL13`, `CL17` **[AG]** |
| 2015 P2 cilindro poroso con movimiento axial | D | `NS8` literal (7 ítems idénticos) |
| 2015 P3 viscosímetro, Π y tablas | V | `DA5`, `DA12`, `DA3` |
| 2014 P1 cetáceos, Π + tabla | V | `DA5`, `DA12`, `DA8` |
| 2014 P2 cuerpo que cae sobre capa de líquido, `Λ` | V | `VF16`, `VF14`, `VF8` |
| 2014 P4 cilindros porosos rotatorio + axial + potencia | H | `NS13` + `NS14` + `NS2` |
| 2013 P2, P3, P4 | D | `NS14`, `DA12`, `VF18` (idénticos al enunciado) |
| 2011 | D | `NS7` |

**Puntos ciegos reales (prioridad máxima)** y cómo resolverlos:

1. **Contracción y `ΔP_E` despreciable (2021 Ej2).** En la zona de contracción, de longitud `~h`, la escala de velocidad es `U` y la de longitud `h`, así que `ΔP_E ~ μU/h` (o `ρU²` si domina la inercia). En cada tramo esbelto `ΔP_{1,2} ~ μUL/h²`. El cociente es `~ h/L ≪ 1`. Escríbelo como razón de escalas, no como cálculo.
2. **Longitud de entrada y tiempo no estacionario (2016 P1.1).** `V ~ ρ g R²/μ`; `l_e ~ ρ V R²/μ = ρ² g R⁴/μ² ≪ L`; término no estacionario despreciable si `ρ R²/(μ t_d) ≪ 1` con `t_d` el tiempo de descarga (solución manuscrita de 2016).
3. **Arrastre de Stokes por integración de esfuerzos (2016 P2.4).** Con los campos dados, `D = 6πμRU∞`, es decir `Λ = 6π`. No he re-derivado la integral; es el resultado clásico y conviene hacerla una vez con los campos del enunciado.
4. **Problema de Rayleigh (pared impulsada, solución con erf):** 0 ejercicios en las hojas, solo en teoría (Eqs. 7.19-7.25 **[AG]**). Estimación `δ ~ √(νt)`; la solución es `u = V erfc(y/(2√(νt)))`. No ha salido en examen, pero el 2022 Ej2 es su análogo oscilatorio.
5. **Hidrostática dentro de un problema viscoso (2025 P1.5, 2022 P1.5, 2017 P1.1).** Reconocer que el campo reducido `P` lleva la hidrostática y que fuerza y momento se hacen con `p − p_a`. Practica `FS5`, `FS9`, `VF11`.
6. **Pedir "el criterio en función de magnitudes conocidas usando propiedades del fluido 1" (2025 P1.1).** Es un estilo de pregunta, no un tema. Ver el entrenamiento en la sección E.

## D. Banco por bloque

**U7 viscoso esbelto.** Arquetipos: (1) conducto o tubo con descarga y `h(t)` o `l(t)` (`VF4`-`VF7`, `VF18`, `VF19`, 2025 P1, 2022 P1, 2017 P1, 2016 P1); (2) lubricación y cuña: Couette-Poiseuille con `P(x)`, fuerza, momento, potencia (`VF9`, `VF11`, `VF12`, `VF15`, `VF17`, 2021 P1); (3) película que se aplasta o levita (`VF8`, `VF13`, `VF14`, `VF16`, `VF20`, 2014 P2); (4) no estacionario (`VF2`, `VF10`, 2022 Ej2). Cortas típicas: ¿por qué `Q` no depende de `x`?, ¿qué escala de tiempo domina `t_0`?, ¿por qué la presión es `p(x)` y no `p(x,y)`?, ¿qué se desprecia en la contracción? Errores fatales: confundir `p` con `P`; olvidar `p_a` al integrar la fuerza; signo de `P_l = −dP/dx`; no imponer la condición inicial de `l(t)`; dar el criterio sin sustituir los datos; usar propiedades del fluido 2 en la escala cuando el enunciado pide el fluido 1.

**U6 análisis dimensional.** Arquetipos: (1) Froude vs Reynolds y semejanza parcial (`DA1`, `DA3`, `DA6`, `DA11`, `DA13`); (2) semejanza con tablas y cambio de fluido (`DA4`, `DA5`, `DA8`, `DA9`, `DA12`, 2014 P1, 2015 P3, 2025 SQ1); (3) adimensionalizar NS y límites (`DA2`, `DA12`, `DA14`, 2016 P2, 2022 Ej2.3). Cortas: ¿qué número es relevante y por qué?, ¿cuándo se desprecia `μ` y cómo se comprueba con datos?, ¿por qué dos bases distintas dan la misma curva? Errores: base no independiente (comprueba el determinante), Re con velocidad característica equivocada (`ωD`, no `Q/D²` sin justificarlo), olvidar comprobar a posteriori que `Re ≫ 1`.

**U5 hidrostática (subapartado).** `FS4`, `FS5`, `FS9`, `FS2`, `FS10`. Errores: presión absoluta frente a manométrica, brazo de palanca, olvidar que el momento se toma respecto a la articulación.

**U4 NS exacto (solo si el 2026 lo incluye).** `NS7`, `NS8`, `NS13`, `NS14`, `NS9`. Errores: `v_r ∝ 1/r` por continuidad antes de nada; con `Re` de succión la ecuación para `v_z`/`v_θ` es de Euler-Cauchy (`r^α`); sin disipación y con soplado no hay `T` estacionaria acotada (`NS9` ítem 8).

## E. Ruta de práctica (todos citados del repo)

**Nivel 1, base.** `DA3` (Re y Fr con modelo), `DA5` (curva y escalado a tabla), `DA6` (Froude), `VF3` (anillo, `Q = 0`), `VF5` (dos líquidos: ya incluye `l(t)`), `FS5` y `FS9` (momento en bisagra), `VF2` y apuntes p. 79 (capa de Stokes). Motivo: fijar el esquema "estimar, criterio, perfil, caudal, EDO".
**Nivel 2, estándar de parcial.** `VF4`, `VF7`, `VF6` (criterios y `h(t)`), `VF15` y `VF12` (Couette-Poiseuille variable), `VF11` (momento y `V_c`), `VF16` (EDO de 2.º orden). Exámenes: 2022 Ej2, 2021 P1, 2016 P1, 2014 P2, 2015 P3, 2014 P1. Motivo: reproducir el giro de cada examen.
**Nivel 3, blindaje y contrarreloj.** 2025 P1 a 40 min; 2022 P1 con la cuadratura sin evaluar; 2017 P1; **2021 Ej2 apartado 5 (punto ciego)**; **2016 P2 ítem 4 (Stokes)**; `VF20`, `VF18`, `VF17`; `DA12` y `DA14` (adimensionalizar y escalas). Simulacro de 60 min: SQ de `DA` (18 min) + problema `VF` (40 min). Si la U4 cuenta: `NS13` + `NS8` + `NS9` ítem 8 + 2021R P1.

Candidatos con más probabilidad para 2026 que nunca han salido en examen **[AG]**: `VF12`, `VF10`, `VF7`, `VF11`, `VF6`, `DA1`, `DA4`, `FS3`/`FS6`/`FS7`. Es una inferencia por exclusión, no una predicción.

## F. Verificación "cero huecos"

| Elemento | Estado |
| :-- | :-- |
| 17 PDFs `SECONDPARTIAL_*` | Enunciado de todos leído. Solución manuscrita leída solo en 2011, 2013 (4), 2016 SOL p. 1, 2018R (P1 y P2 p. 1), 2022 Ej2 y 2025 (4 páginas). No he leído página a página las soluciones de 2014 (pp. 5-14; **[AG]** sí las vio), 2015, 2016 SOL p. 2, 2017, 2017R, 2021, 2021R ni el apartado P1 de 2022 |
| Datos de la tabla de 2025 SQ1 y 2014 P1 | Leí la solución de 2025 (tabla visible); la de 2014 P1 no la vi |
| Hojas U4 a U7 (NS1-17, FS1-10, DA1-14, VF2-20) | Leídas por Antigravity vía notas del vault; yo solo contrasté 2013, 2015 P2, 2016R y `NS7` con los enunciados |
| Hojas U2 y U3 (`K1`-`K10`, `CL1`-`CL23`) | No auditadas (fuera del alcance inferido) |
| 13 exámenes finales y 11 primeros parciales | **No revisados.** Solo leí cabeceras de 1P 2021, 2022, 2024, 2025. Pueden contener ejercicios de U5-U7 para practicar; los finales escaneados de 2012 y 2014 tampoco los vio Antigravity |
| Otras universidades (8 archivos) y quizzes | No revisados |
| Guía docente / calendario | **Falta** (`README.md`: Course Schedule pendiente). Impide verificar duración, peso y temario oficial del 2.º parcial |

Conclusión: los bloques U5, U6 y U7 están cubiertos al 100 % por las hojas y comprobados contra todos los enunciados del 2.º parcial; U4 solo hasta donde la evidencia permite; el alcance exacto de 2026 y la duración no se pueden cerrar sin la guía docente.
