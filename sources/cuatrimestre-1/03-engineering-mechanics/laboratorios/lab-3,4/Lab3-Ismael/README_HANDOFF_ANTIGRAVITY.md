# Handoff & Context Briefing — Lab Sessions 3 & 4 (Compound Double Pendulum)

**Asignatura:** Mechanics Applied to Aerospace Engineering (UC3M, Bachelor in Aerospace Engineering, 26/27-S1)  
**Grupo:** Laboratory Group LB (Group B) — **Ismael Martín Díez**, **David Martín García**, **Alejandro Ranz Remartínez**

Este paquete contiene **todo** el trabajo realizado hasta ahora (bloque teórico y numérico completo) junto con los documentos oficiales de referencia y las instrucciones exactas para que puedas continuar en otro ordenador con tu propio Antigravity sin perder contexto, formato ni notación.

> **Estado 5 Dec 2026 (v4, definitiva por ahora).** Sesión 4 hecha: vídeo `VID20261204193216.mp4` (31,2 s, 60,01 fps, 4K), barras Short–Short. Tracking sin Image Processing Toolbox (mismo método que `Track_Video_DoublePendulum_v2.m`) → `tracking_raw_LB.mat`, fotogramas 600–1866. En `main_exp.m`: `t_start = 1.300` (fotograma 679, la mano ya no toca la barra; la suelta es gradual entre 674 y 678) y `t_stop = 19.50` (fotograma 1770, antes de que entre la mano). Resultados: 18,18 s de movimiento libre, acuerdo con la simulación 0,27 s, pérdida del 87 % de la energía liberable. Ya no queda ningún `[Pending Session 4]` en `main.tex`. Entrega: `Group_LB_Martin_Martin_Ranz.zip`. La versión de David (`Overleaf_Lab3_4_..._FINAL`) partía de la v2 y solo se usó como guía.

> **Correcciones v2 (2 Dec 2026, revisión de Ismael). Mandan sobre cualquier regla de abajo que las contradiga.**
> 1. **Citas:** la guía (`mechanics_labs.pdf`, p. 13) exige citar la bibliografía desde el texto. Las dos referencias se citan con `\cite{lab_guidelines}` y `\cite{lab34_slides}` (introducción, modelo, `ode23s`, phase portraits, diferencias finitas).
> 2. **Phase portraits:** `Fig. 4` lleva los tres tipos de la slide 16 en 4 paneles: (a) $\dot\theta_1$ vs $\theta_1$, (b) $\dot\theta_2$ vs $\theta_2$, (c) $\theta_2$ vs $\theta_1$, (d) $\dot\theta_2$ vs $\dot\theta_1$. No se descarta ninguno por "redundante".
> 3. **Signo vertical del vídeo:** la plantilla del profesor (`Track_Video_DoublePendulum_v2.m`) ya hace `P(:,2,:) = H - P(:,2,:)`. `main_exp.m` parte de los píxeles **crudos** (`tracking_raw_LB.mat`) y voltea **una sola vez**; no añadir otro `-y` (con dos volteos la gravedad apunta hacia arriba). `main_exp.m` imprime un "gravity check".
> 4. **(v3, 3 Dec)** Sin horizonte $t_h$ ni simulación de comparación con tolerancias más estrictas: el informe da los rangos de toda la simulación y dice en una frase que, por la sensibilidad (Sección 3.5), tras los primeros segundos las curvas son solo cualitativas. Tampoco se imprime ni se comenta la comparación con la fórmula rectangular de la inercia: solo las tres inercias con extremos redondeados.
> 5. **Extra credit (v3, 3 Dec):** todo con `ode23s`, como pide la guía; la perturbación con `RelTol = 1e-11`, `AbsTol = 1e-13`, sin `ode89` ni segunda integración. Resultado: 45° separación ≤ 1.2e-9 rad en 20 s; 135° supera 0.1 rad a t ≈ 9.4 s. El informe avisa en una frase de que el error del solver es del orden de ε, así que ese instante puede moverse, pero el contraste 45°/135° no.
> 6. **Energía:** la escala es $E_{av} = E_0(0) - V_{0,\min}$ en ambos scripts; la deriva de $E_0$ es amortiguamiento numérico del solver (baja con tolerancias más estrictas), no fricción.
> 7. **Barras asignadas:** `main_num.m` lee de `exp_data.mat` las barras, las condiciones iniciales medidas y la duración. Todas las cifras de la Sección 3, incluida la 3.5, cambian con la pareja asignada: re-ejecutar y copiar los `fprintf` al `.tex`.
> 8. **Viernes (Sesión 4):** grabar >= 20 s a 60 fps con trípode, anotar qué barra va arriba y cuál abajo, soltar desde reposo. En la plantilla del profesor poner `Lp1`/`Lp2` de las barras asignadas, ejecutar hasta el final del bucle de tracking (antes de su post-proceso) y guardar `save('tracking_raw_LB.mat','P','status','frameRate','H')`. Después: `upper`/`lower`/`t_start` en `main_exp.m`, ejecutar `main_exp.m` y luego `main_num.m`.

---

## 1. Contenido exacto de este `.zip`

1. `README_HANDOFF_ANTIGRAVITY.md` — esta guía rápida + prompts listos para poner en contexto al Antigravity del otro ordenador.
2. `LAB3-4_Master_Plan_and_Blueprint.md` — plan maestro con las derivaciones completas, auditoría de reglas de evaluación, diccionario de notación oficial, presupuesto de 10 páginas y checklist de la Sesión 4.
3. `Overleaf_Lab3-4_LB_Martin_Martin_Ranz.zip` — proyecto listo para subir directamente a Overleaf y compilar en PDF (contiene `main.tex` + 7 figuras `.png` en `figures/`).
4. `overleaf_project/` — copia descomprimida y editable (`main.tex` + `figures/*.png`) para seguir trabajando localmente sin tener que abrir el zip de Overleaf:
   - `figures/fig1a_model.png`, `fig1b_inertia.png`, `fig1c_forces.png` (capturas literales a alta resolución de las diapositivas 2, 4 y 7 de `Lab_3-4_notes.pdf`).
   - `figures/num_kinematics_traj.png`, `phase_portraits.png`, `num_energies.png`, `perturbation_study.png` (generadas por `main_num.m`).
5. `code_LB_Martin_Martin_Ranz/` — carpeta de código MATLAB:
   - `main_num.m` (ejecutado y verificado sin errores en MATLAB R2025a) + sus 4 `.png` exportados en `figures/`.
6. `reference_docs/` — **SOLO LECTURA (no modificar nunca)**:
   - `Lab_3-4_notes.pdf` — diapositivas oficiales de las sesiones 3 y 4.
   - `mechanics_labs.pdf` — guía general de laboratorios de la asignatura (§3 Compound Double Pendulum + normas de gráficas/redacción).
   - `example.pdf` y `example2.pdf` — ejemplos oficiales de estilo de código MATLAB del profesor.
   - `LAB1_main_reference.m` — nuestro `main.m` de la Sesión 1 (evaluado con un **10**), referencia directa de formato, comentarios `%` y salidas `fprintf`.

---

## 2. Estado actual del proyecto (qué está hecho y qué falta)

### Ya completado y verificado
- **Teoría y derivación completa en `overleaf_project/main.tex`:**
  - `Title Page` estilo UC3M Lab 1 + índice `Contents` compacto arriba de la pág. 2 (`tocloft`) sin sacrificar página entera.
  - `1. Introduction`, `2.1 Experimental Setup` (Tabla 1, protocolo de vídeo, escalado px$\to$m, `unwrap`/`atan2`, diferencias finitas centradas de 2.º orden), `2.2 Theoretical Model` (GDL, momento de inercia exacto con puntas redondeadas por Steiner en dos pasos, cinemática, 6 ecuaciones de Newton–Euler, eliminación al sistema $2\times 2$ y Eqs. 3.14–3.16, energía $T_0, V_0, E_0$ y prueba $\mathrm{d}E_0/\mathrm{d}t = 0$) y `2.3 Numerical Implementation` (`ode23s` + Tabla 2 con parámetros nominales pre-Sesión 4: barra Larga + Media).
  - `3.2 Numerical Simulation & Phase Portraits`, `3.3 Numerical Energy Conservation` y `3.5 Perturbation in Initial Conditions (Extra Credit)` ($\theta_0 = 45^\circ$ y $135^\circ$, $\varepsilon = 10^{-10}\text{ rad}$), todos discutidos físicamente antes y después de cada figura con cifras reales impresas por MATLAB.
  - Márgenes y espaciados compactados (`top=1.7cm, bottom=1.8cm, left=1.8cm, right=1.8cm`, `titlesec`, alturas de figuras optimizadas) para compilar alrededor de **~7.6–7.8 páginas** actuales y dejar ~2.2–2.4 páginas libres para el bloque experimental dentro del límite de 10 páginas.
- **Código numérico `code_LB_Martin_Martin_Ranz/main_num.m`:**
  - Implementa `diffeq`, `bar_inertia` y `wrap_break(th, y)` siguiendo el estilo escueto de `LAB1_main_reference.m` y `example.pdf`/`example2.pdf`.
  - Genera las 4 figuras con leyendas horizontales externas (`'Location', 'northoutside', 'Orientation', 'horizontal'`) sin solapamientos y fondo blanco (`theme(fig, 'light')`).
  - Imprime por `fprintf` sencillo **todos** los valores e intervalos numéricos citados en `main.tex`.

### Pendiente (Sesión 4 experimental)
- **A propósito NO se ha generado aún `main_exp.m`:** se creará cuando tengáis los datos reales del laboratorio.
- Quedan marcados con `[Pending Session 4]` los apartados experimentales de `main.tex`: párrafo de configuración asignada en `2.1`, toda la sección `3.1 Experimental Kinematics and Energy` (`Fig. 2`), toda la sección `3.4 Comparison Between Experimental and Numerical Results` (`Fig. 6`) y la viñeta experimental final de `4. Conclusion`.
- Para la entrega final en Aula Global tras completar la Sesión 4, el paquete debe llamarse `Group_LB_Martin_Martin_Ranz.zip` conteniendo `Report_LB_Martin_Martin_Ranz.pdf` ($\le 10$ págs.) y la carpeta `code_LB_Martin_Martin_Ranz/` con `main_exp.m` y `main_num.m` ejecutables de forma 100 % autónoma (sin dependencias externas).

---

## 3. Reglas estrictas para tu Antigravity (NO romperlas al editar)

Tu Antigravity en otro ordenador no tendrá el `AGENTS.md`, el historial de conversación ni la skill `humanizer` instalados de serie, así que **debe** respetar estas reglas en cualquier modificación:

1. **Solo lectura de fuentes del profesor:** nunca modificar ni borrar nada dentro de `reference_docs/`.
2. **Tope de 10 páginas PDF:** contando portada y `References`. Antes de añadir párrafos o agrandar figuras, vigilar el margen de páginas en Overleaf.
3. **Notación exacta de la asignatura (`mechanics_lecture_notes.pdf`):**
   - Usa las macros ya definidas en `main.tex`: `\vect{}` para vectores (negrita, **prohibido** usar `\hat{}` o poner punto encima de vectores) y `\tens{}` para tensores con doble barra (`\overline{\overline{...}}`).
   - `\ddt{}{0}` se usa **solo** para derivadas vectoriales respecto al marco $S_0$ (las derivadas de escalares como $\frac{\mathrm{d}E_0}{\mathrm{d}t}$ van sin barra vertical).
   - Energía cinética **siempre** $T_0^{B_i}, T_0$ (nunca $K_0$).
4. **Bibliografía y *recalls*:**
   - Citar las dos referencias desde el texto con `\cite{...}` (guía p. 13; ver Correcciones v2).
   - `References` debe contener **exclusivamente 2 fuentes**: `mechanics_labs.pdf` y `Lab_3-4_notes.pdf`.
   - **Sí** usar *recalls* a ecuaciones (`Eq. (\ref{eq:...})`), figuras (`Fig.~\ref{...}`) y tablas (`Table~\ref{...}`).
5. **Reglas de gráficos y MATLAB (sin florituras):**
   - `Fig. 1` usa capturas literales de las slides (`fig1a_model.png`, `fig1b_inertia.png`, `fig1c_forces.png`); no rehacer en TikZ.
   - `Fig. 4` (Phase Portraits) incluye los tres tipos de la slide 16 en 4 paneles (ver Correcciones v2).
   - Integrador obligatorio: `ode23s` con vector estado columna **posiciones primero**: `X = [th1; th2; th1d; th2d]`. El Extra Credit también usa `ode23s` (`RelTol = 1e-11, AbsTol = 1e-13`; ver Correcciones v2, punto 5).
   - Comentarios `%` escuetos (1–4 palabras o `[unidades]`), sin tests unitarios (`assert`), sin ajustes de Lyapunov (`polyfit`) ni extensiones no pedidas (como modelado de amortiguamiento).
   - **Coherencia MATLAB–Informe:** cualquier cifra exacta o intervalo que aparezca en el `.tex` debe imprimirse directamente mediante `fprintf` sencillo en `main_num.m` o `main_exp.m`.
   - Leyendas horizontales externas `'Location', 'northoutside', 'Orientation', 'horizontal'`, fondo blanco (`theme(fig, 'light')`), intérprete `latex` y unidades entre `[...]`.
6. **Dos trampas ya prevenidas para cuando hagáis `main_exp.m` en Sesión 4:**
   - **Signo vertical de vídeo:** si la plantilla de tracking devuelve píxeles con $+Y$ hacia abajo, voltear **una sola vez** sobre los píxeles crudos (`y = H - row`), como hace `main_exp.m`; la plantilla del profesor ya voltea, así que no se añade otro `-y`.
   - **Porcentaje de pérdida energética:** nunca dividir por `abs(E0(1))` (cerca de la suelta horizontal $E_0(0) \approx 0$ y diverge); referir la disipación a la energía disponible respecto al equilibrio inferior $E_0(0) - V_{0,\min}$, con $V_{0,\min} = -[m_1 R_1 + m_2(L_1 + R_2)]g$.
7. **Estilo de redacción anti-IA (`humanizer`):**
   - Inglés académico formal en 1.ª persona plural (*"we obtain"*) o impersonal, sin contracciones, sin `I` ni muletillas IA (*moreover, additionally, delve, underscore, pivotal, testament, showcasing, tapestry, beacon, realm, multifaceted, foster, intertwine, seamless, crucial, notably, highlight/highlighting, comprehensive, leverage, utilize, in order to, due to the fact that, not only/not just, guiones largos `---`, listas **`Negrita:` explicación***).
   - Alternar frases cortas y medias, anclando cada afirmación en valores impresos por MATLAB, y comentar **toda** figura justo antes y después (nunca dejar una gráfica sin discusión física).
8. **Higiene de archivos:** al modificar figuras o `.tex`, actualizar tanto `overleaf_project/` como `Overleaf_Lab3-4_LB_Martin_Martin_Ranz.zip` y eliminar cualquier archivo viejo/obsoleto para no acumular versiones duplicadas.

---

## 4. Prompts listos para copiar y pegar al Antigravity del compañero

### Prompt 1 — Puesta en contexto inicial (úsalo nada más abrir la carpeta descomprimida)

```text
Lee primero de principio a fin:
1. `README_HANDOFF_ANTIGRAVITY.md`
2. `LAB3-4_Master_Plan_and_Blueprint.md`
3. `code_LB_Martin_Martin_Ranz/main_num.m`
4. `overleaf_project/main.tex`

Usa `reference_docs/` únicamente como consulta de solo lectura (sin modificarlo jamás). Respeta de forma estricta todas las reglas de la Sección 3 del README (notación de apuntes, cero \cite en el cuerpo, solo 2 entradas en References, máximo 10 páginas PDF, estilo escueto de MATLAB sin assert/polyfit/florituras, coherencia total entre fprintf y el .tex, y estilo anti-IA sin muletillas).

De momento NO modifiques nada ni generes código experimental todavía: confírmame que entiendes el estado actual del proyecto, el formato exacto y qué parte queda pendiente para cuando tengamos la Sesión 4 o te pida cambios concretos.
```

### Prompt 2 — Para trabajar después (ajustes teóricos o integración de la Sesión 4)

```text
Siguiendo estrictamente `README_HANDOFF_ANTIGRAVITY.md` y `LAB3-4_Master_Plan_and_Blueprint.md`, realiza los siguientes cambios sin añadir florituras ni dejar versiones antiguas:

[DESCRIBIR AQUÍ LOS CAMBIOS O PEGAR LOS DATOS DE LA SESIÓN 4:
- Barra superior (Body 1): l1 = [X] mm, L1 = [X] mm, m1 = [X] g
- Barra inferior (Body 2): l2 = [X] mm, L2 = [X] mm, m2 = [X] g
- Colores P1, P2, P3 y archivo de vídeo/tracking + plantilla del profesor]

Recuerda:
- Todo dato numérico nuevo citado en `overleaf_project/main.tex` debe salir impreso por `fprintf` en MATLAB.
- Mantén leyendas `'northoutside'` horizontales sin solapamiento, notación $T_0^{B_i}/V_0^{B_i}/E_0^{B_i}$ sin gorros en vectores, las dos referencias citadas con `\cite` y tope total <= 10 páginas.
- Al terminar, ejecuta los `.m` en MATLAB para verificar 0 errores e inspecciona las figuras generadas antes de empaquetar de nuevo `Overleaf_Lab3-4_LB_Martin_Martin_Ranz.zip`.
```
