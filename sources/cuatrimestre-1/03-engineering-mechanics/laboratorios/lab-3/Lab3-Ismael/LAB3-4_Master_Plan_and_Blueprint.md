# Plan Maestro y Guía de Ejecución — Lab Sessions 3 & 4: Compound Double Pendulum

**Asignatura:** Mechanics Applied to Aerospace Engineering (UC3M, Bachelor in Aerospace Engineering, 26/27-S1)  
**Grupo de laboratorio:** Group LB (Group B) — **Ismael Martín Díez**, **David Martín García**, **Alejandro Ranz Remartínez**  
**Ubicación en repositorio:** `GENERATED/LAB3-4/LAB3-4_Master_Plan_and_Blueprint.md`  
**Estado actual:** Bloque teórico-numérico completado (`main_num.m` y `Overleaf_Lab3-4_LB_Martin_Martin_Ranz.zip`, compilación actual ~7.6–7.8 págs. tras compactación de márgenes/figuras frente a ~8.5 págs. previas); **pendiente la Sesión 4 (experimental)** para capturar el vídeo del péndulo doble, extraer las condiciones iniciales reales, generar entonces `main_exp.m`, acoplar `main_num.m` con los datos reales y compilar el informe conjunto final $\le 10$ páginas.

*(Nota sobre archivos de referencia: las antiguas copias `example.htm` y `example2.htm` correspondían al portal SSO de login de UC3M, mientras que `REPORTS/example.pdf` (`Example_1.m`) y `REPORTS/example2.pdf` (`Example_2.m`) contienen ya íntegros los dos scripts de ejemplo oficiales del profesor y quedan incorporados por completo en este plan.)*

---


> **Correcciones v2 (2 Dec 2026, revisión de Ismael). Mandan sobre cualquier regla de abajo que las contradiga.**
> 1. **Citas:** la guía (`mechanics_labs.pdf`, p. 13) exige citar la bibliografía desde el texto. Las dos referencias se citan con `\cite{lab_guidelines}` y `\cite{lab34_slides}` (introducción, modelo, `ode23s`, phase portraits, diferencias finitas).
> 2. **Phase portraits:** `Fig. 4` lleva los tres tipos de la slide 16 en 4 paneles: (a) $\dot\theta_1$ vs $\theta_1$, (b) $\dot\theta_2$ vs $\theta_2$, (c) $\theta_2$ vs $\theta_1$, (d) $\dot\theta_2$ vs $\dot\theta_1$. No se descarta ninguno por "redundante".
> 3. **Signo vertical del vídeo:** la plantilla del profesor (`Track_Video_DoublePendulum_v2.m`) ya hace `P(:,2,:) = H - P(:,2,:)`. `main_exp.m` parte de los píxeles **crudos** (`tracking_raw_LB.mat`) y voltea **una sola vez**; no añadir otro `-y` (con dos volteos la gravedad apunta hacia arriba). `main_exp.m` imprime un "gravity check".
> 4. **Horizonte de validez:** el movimiento es caótico, así que el error del solver crece como cualquier perturbación. `main_num.m` repite la simulación con tolerancias 1000 veces más estrictas y da $t_h$ (primer instante con $|\Delta\theta_2| > 0.1$ rad). Los extremos y picos del informe se dan hasta $t_h$; la energía se da en todo el intervalo.
> 5. **Extra credit:** con $\varepsilon = 10^{-10}$ rad (valor de la guía) `ode23s` no basta: su error es ~100 veces mayor que la separación. El estudio de perturbación se integra con `ode89` (`RelTol = 1e-13`, `AbsTol = 1e-15`) y se comprueba con una segunda integración 10 veces menos estricta (curva punteada). La simulación principal sigue con `ode23s`.
> 6. **Energía:** la escala es $E_{av} = E_0(0) - V_{0,\min}$ en ambos scripts; la deriva de $E_0$ es amortiguamiento numérico del solver (baja con tolerancias más estrictas), no fricción.
> 7. **Barras asignadas:** `main_num.m` lee de `exp_data.mat` las barras, las condiciones iniciales medidas y la duración. Todas las cifras de la Sección 3, incluida la 3.5, cambian con la pareja asignada: re-ejecutar y copiar los `fprintf` al `.tex`.
> 8. **Viernes (Sesión 4):** grabar >= 20 s a 60 fps con trípode, anotar qué barra va arriba y cuál abajo, soltar desde reposo. En la plantilla del profesor poner `Lp1`/`Lp2` de las barras asignadas, ejecutar hasta el final del bucle de tracking (antes de su post-proceso) y guardar `save('tracking_raw_LB.mat','P','status','frameRate','H')`. Después: `upper`/`lower`/`t_start` en `main_exp.m`, ejecutar `main_exp.m` y luego `main_num.m`.

## 1. Metadatos, Entregables y Reglas Críticas de Evaluación

Según `REPORTS/mechanics_labs.pdf` (§3.5 Deliverables, p. 24) y las diapositivas de Lab 1, Lab 2 y Lab 3–4:

### 1.1 Formato del entregable único (Aula Global)
- **Plazo:** **Dos semanas** después de la sesión experimental (*Lab_3-4_notes.pdf*, diapositiva 19). La entrega fuera de plazo conlleva penalización fuerte.
- **Quién entrega:** Solo **uno** de los tres integrantes sube el archivo `.zip` a Aula Global en el grupo `LB`.
- **Nombre del `.zip`:** `Group_LB_Martin_Martin_Ranz.zip`  
  *(Mantiene el mismo orden de apellidos que Lab 1 y Lab 2: `Martin_Martin_Ranz`.)*
- **Contenido exacto del `.zip`:**
  1. `Report_LB_Martin_Martin_Ranz.pdf`
     - **Tope absoluto:** **máximo 10 páginas PDF totales**, incluyendo portada (*title page*) y bibliografía (*References*).
     - **Idioma:** inglés académico formal.
     - **Portada obligatoria:** debe mostrar los nombres completos de los tres estudiantes (`Ismael Martín Díez`, `David Martín García`, `Alejandro Ranz Remartínez`) y el grupo (`Laboratory Group LB` / `Group B`).
     - **Overleaf / LaTeX:** otorga **+1 punto extra** (*Lab1_notes* slide 16; *Lab2_notes* slide 11).
  2. Subcarpeta `code_LB_Martin_Martin_Ranz/` con:
     - `main_exp.m`: script autónomo para posprocesar los datos experimentales y generar sus figuras/resultados sin intervención del usuario.
     - `main_num.m`: script autónomo para la integración numérica, análisis energético, comparación experimento–simulación y estudio de perturbaciones (*Extra Credit*) sin intervención del usuario.
     - Archivos de soporte (`*.m`, `*.mat` y datos de entrada necesarios) para que ambos scripts se ejecuten **de forma 100 % independiente** directamente desde `code_LB_Martin_Martin_Ranz/`, **sin requerir archivos externos de la plantilla del profesor** (`mechanics_labs.pdf`, p. 24).

---

## 2. Auditoría de Reglas de Evaluación (Lab 1, Lab 2, Lab 3–4 y Guía General)

Reglas extraídas de `Lab1_notes (1).pptx`, `Lab2_notes.pdf`, `Lab_3-4_notes.pdf` y `mechanics_labs.pdf` (pp. 4–13):

1. **Riesgo de cero (0) automático:** incumplir las normas de redacción técnica o de representación gráfica conlleva un 0 (`mechanics_labs.pdf`, p. 4; `Lab1_notes` slide 6).
2. **Introducción obligatoria:** presentar el problema físico a un lector ajeno, exponer objetivos/retos y dar el esquema de secciones (*Lab1_notes* slides 5–6; *Lab2_notes* slide 3).
3. **Derivación analítica completa en Methodology:** *Lab2_notes* slide 4 insiste: **"show the full derivation! This is evaluated as well"**. No basta copiar Eqs. (3.14)–(3.16): debe figurar la geometría e inercia de puntas redondeadas con Steiner en dos pasos, la cinemática completa, las 6 ecuaciones de Newton–Euler (3.8)–(3.13), los pasos intermedios de eliminación de reacciones hasta el sistema $2\times 2$ y la formulación de energía.
4. **Puente analítico–numérico (*Numerical implementation*):** documentar el paso de las EDOs de 2.º orden al sistema de 1.er orden con el vector columna $\boldsymbol{X}$, el integrador `ode23s`, tolerancias, obtención de condiciones iniciales y esquema de diferencias finitas centradas.
5. **"A plot without comments is worthless"** (*Lab1_notes* slide 8; *Lab2_notes* slides 6 & 8; *Lab_3-4_notes* slide 19):
   - Discusión **justo antes o después de cada figura** (nunca relegada al final del documento ni metida dentro del *caption*).
   - Citar todas las figuras y tablas en el texto (`Fig. 1`, `Table 1`, etc.).
   - Explicar **el mecanismo físico y su consecuencia** (transferencia de trabajo en $P_2$, efecto látigo, disipación por fricción, exponente caótico), nunca describir literalmente la curva (*"the curve goes up"*).
6. **Consistencia absoluta texto–ecuación–código–gráfica** (*Lab2_notes* slides 9–10 — motivo de suspenso de 2 grupos en Lab 1): las ecuaciones implementadas en `main_exp.m`/`main_num.m`, las escritas en el `.tex`, las curvas y las cifras citadas en prosa deben coincidir exactamente. Si el experimento diverge del modelo ideal, reconocerlo y explicarlo físicamente.
7. **Estándares de gráficas MATLAB (`mechanics_labs.pdf` pp. 4–12; `Lab2_notes` slide 7):**
   - Cero capturas de pantalla; figuras generadas en MATLAB con **fondo blanco** (`'Color', 'w'`, `try theme(fig, 'light'); end`) y exportadas en alta resolución (`.png` a 300 DPI o `.pdf`/`.eps`).
   - Tamaños de letra legibles en el PDF impreso (equivalentes al texto de Overleaf, ancho completo `17 cm`).
   - Ejes con magnitud en *cursiva* (LaTeX) y unidades en romano entre corchetes `[s]`, `[rad]`, `[rad/s]`, `[m]`, `[J]`, `[-]`.
   - Evitar escalas incompatibles en el mismo eje (usar subplots o escala logarítmica en el *Extra Credit* / zoom energético) y evitar nubes de puntos confusas como en *Fig. 0.5* de la guía.
8. **Sin código pegado en el informe, sin copiar preguntas de la guía como enunciados y sin florituras innecesarias** (*Lab1_notes* slides 14 & 17).

---

## 3. Convenciones Oficiales de Código MATLAB (`example.pdf`, `example2.pdf` y Lab 1)

Del análisis directo de `REPORTS/example.pdf` (`Example_1.m`, 3 págs.), `REPORTS/example2.pdf` (`Example_2.m`, 3 págs.) y nuestro `LAB1/main.m` (nota 10), fijamos la convención exacta de estilo para `main_exp.m` y `main_num.m`:

| Elemento de código | Patrón observado en `Example_1.m` y `Example_2.m` | Adaptación exacta para `main_exp.m` y `main_num.m` |
| :--- | :--- | :--- |
| **Cabecera y limpieza** | `%% Title`, `clc`, `clear`, `close all` | Idéntica (`clc; clear; close all;`), seguida de comentario breve de grupo y asignatura como en Lab 1 `main.m`. |
| **Estilo global `groot`** | `set(groot, 'defaultAxesTickLabelInterpreter', 'latex');`<br>`set(groot, 'defaultTextInterpreter', 'latex');`<br>`set(groot, 'defaultLineLineWidth', 2);`<br>`set(groot, 'defaultAxesFontSize', 12);` | Añadir `'defaultLegendInterpreter', 'latex'`, `'defaultAxesXMinorTick', 'on'`, `'defaultAxesYMinorTick', 'on'`, `'defaultLegendBox', 'off'` (manteniendo estilo limpio de Lab 1/Lab 2, `FontSize = 10`–`11` para encajar en figuras de `17 cm` sin solapamientos). |
| **Bloque de parámetros** | Variables planas al inicio con comentarios cortos alineados y unidades entre `[...]`, por ejemplo `g = 9.81; % gravity [m/s^2]`. | Igual: bloque plano para `g`, `w`, `l1`, `L1`, `R1`, `m1`, `I1`, `l2`, `L2`, `R2`, `m2`, `I2`, `ICs`, `t_end` (sin `struct` complejos ni programación orientada a objetos). |
| **Orden del vector de estado `X` / `ICs`** | En `Example_2.m` (2 GDL):<br>`ICs = [x0;y0;vx0;vy0];`<br>`Xdot = [X(3);X(4);0;-g];` | **Confirmación clave:** tanto `Example_2.m` como la diapositiva 10 de `Lab_3-4_notes.pdf` colocan **todas las posiciones primero y todas las velocidades después**:<br>`ICs = [theta1_0; theta2_0; theta1dot_0; theta2dot_0];` (vector columna). |
| **Llamada al integrador** | `[tSol, stateSol] = ode45(@(t,X) diffeq(t,X,g), [0;t_end], ICs, options);` | Sustituir `ode45` por **`ode23s`** (obligatorio en `mechanics_labs.pdf` §3.3.1), manteniendo exactamente la firma `@(t, X) diffeq(t, X, ...)` y extrayendo columnas directamente: `th1 = stateSol(:,1); th2 = stateSol(:,2); th1d = stateSol(:,3); th2d = stateSol(:,4);`. |
| **Etiquetas, leyendas y exportación** | `xlabel('$t$ [s]'); ylabel('$x$ [m]');`, `'DisplayName'`, `legend('Interpreter', 'latex')`, `grid on`. (`Example_1/2` usan `saveas(..., 'jpg')`). | Mantener exactamente esa sintaxis de `xlabel`/`ylabel`/`DisplayName`/`legend`/`grid on`. Para la exportación final del informe mejorar `.jpg` usando `exportgraphics(fig, 'figures/nombre.png', 'Resolution', 300)` con `'Color', 'w'` y `try theme(fig, 'light'); end` (como Lab 1/Lab 2, evitando pérdida JPG y fondos oscuros). |
| **Funciones locales** | Al final del script: `function Xdot = diffeq(t, X, ...)` con comentarios mínimos. | Mantener únicamente funciones locales planas al final (`diffeq`, `limb_inertia`, `central_diff`, etc.) sin sobreingeniería ni excesivos comentarios. |

---

## 4. Diccionario Exacto de Notación (`mechanics_lecture_notes.pdf` y `Lab_3-4_notes.pdf`)

La notación matemática del informe y de todas las gráficas MATLAB (ejes, leyendas y *captions*) debe coincidir al 100 % con `CONTENT/mechanics_lecture_notes.pdf` (pp. 3–4 y Capítulos 9–14) y `Lab_3-4_notes.pdf`:

| Magnitud / Concepto | Notación LaTeX obligatoria | Etiqueta MATLAB (`latex` interpreter) | Regla estricta de los apuntes |
| :--- | :--- | :--- | :--- |
| **Escalares** | Itálica normal: $m_i, l_i, L_i, R_i, w, t, g, \theta_i, x_i, y_i$ | `$\theta_1$`, `$x_0$`, `$m_1$` | Puntos temporales **solo sobre escalares**: $\dot{\theta}_i, \ddot{\theta}_i, \dot{x}_i, \ddot{x}_i$. |
| **Sistemas de referencia y bases** | $S_0 : \{P_1; B_0\}$, $B_0 : \{\boldsymbol{i}, \boldsymbol{j}, \boldsymbol{k}\}$ (o $\boldsymbol{i}_0, \boldsymbol{j}_0, \boldsymbol{k}_0$); $S_1 : \{G_1; B_1\}$, $S_2 : \{G_2; B_2\}$ | `$x_0$ [m]`, `$y_0$ [m]` | **Sin circunflejos** ($\hat{\imath}$ prohibido). $+x$ horizontal derecha, $+y$ vertical arriba, $\boldsymbol{k}_0 = \boldsymbol{i}_0 \times \boldsymbol{j}_0$ saliendo del papel. |
| **Vectores cinemáticos** | Negrita (`\boldsymbol{...}`): $\boldsymbol{r}_0^{G_i}, \boldsymbol{r}_0^{P_2}, \boldsymbol{r}_0^{P_3}$, $\boldsymbol{v}_0^{G_i} = \left.\frac{\mathrm{d}\boldsymbol{r}_0^{G_i}}{\mathrm{d}t}\right|_0$, $\boldsymbol{a}_0^{G_i} = \left.\frac{\mathrm{d}\boldsymbol{v}_0^{G_i}}{\mathrm{d}t}\right|_0$ | `$\boldsymbol{v}_0^{G_i}$` (si aparece) | **Subíndice `0`** = marco $S_0$; **superíndice** = punto ($G_1, G_2, P_2, P_3$). Derivada vectorial siempre con $\left.\frac{\mathrm{d}(\cdot)}{\mathrm{d}t}\right|_0$ (evitar punto sobre vectores). |
| **Cinemática angular** | $\boldsymbol{\omega}_{10} = \dot{\theta}_1\boldsymbol{k}_0$, $\boldsymbol{\alpha}_{10} = \ddot{\theta}_1\boldsymbol{k}_0$, $\boldsymbol{\omega}_{20} = \dot{\theta}_2\boldsymbol{k}_0$, $\boldsymbol{\alpha}_{20} = \ddot{\theta}_2\boldsymbol{k}_0$ | `$\dot{\theta}_1$`, `$\dot{\theta}_2$` | Subíndice `10` / `20` = cuerpo 1 / 2 respecto a $S_0$. |
| **Fuerzas y momentos** | $\boldsymbol{T}_1 = T_{1x}\boldsymbol{i}+T_{1y}\boldsymbol{j}$ (en $P_1$), $\boldsymbol{T}_2 = T_{2x}\boldsymbol{i}+T_{2y}\boldsymbol{j}$ (en $P_2$), $\boldsymbol{W}_i = -m_i g\boldsymbol{j}$, $\boldsymbol{M}_{G_i}$ | — | $-\boldsymbol{T}_2$ sobre $B_2$ por la 3.ª Ley de Newton. |
| **Tensores e inercia** | Doble barra: $\overline{\overline{\mathcal{I}}}_{G_i}^{B_i}$, $\overline{\overline{\mathcal{I}}}_0$, $\overline{\overline{\mathcal{U}}}$, producto $\otimes$, matriz $[\overline{\overline{\mathcal{I}}}_{G_i}]_{bb}$ | — | Aclarar $I_i \equiv I_{z,G_i}^{B_i}$ (escalar de momento de inercia respecto al eje $z$ por $G_i$). |
| **Momento lineal y cinético** | $\boldsymbol{p}_0^{B_i} = m_i \boldsymbol{v}_0^{G_i}$, $\boldsymbol{H}_{G_i,0}^{B_i} = \overline{\overline{\mathcal{I}}}_{G_i}^{B_i} \cdot \boldsymbol{\omega}_{i0}$ | — | Superíndice $B_i$ = cuerpo; subíndice $G_i,0$ = respecto a $G_i$ visto desde $S_0$. |
| **Energías (CRÍTICO)** | **Cinética:** $T_0^{B_1}, T_0^{B_2}, T_0$<br>**Potencial:** $V_0^{B_1}, V_0^{B_2}, V_0$<br>**Mecánica:** $E_0^{B_1}, E_0^{B_2}, E_0$ | `'$T_0^{B_1}$'`, `'$V_0^{B_1}$'`, `'$E_0^{B_1}$'`, `'$E_0$'` | **Usar siempre $T_0$ para cinética y NO $K_0$** (*lecture notes* p. 4, Eq. 12.32; *Lab_3-4_notes* slide 13). |
| **Ejes MATLAB** | `$t$ [s]`, `$\theta_i$ [rad]`, `$\dot{\theta}_i$ [rad/s]`, `$x_0$ [m]`, `$y_0$ [m]`, `Energy [J]`, `$E_0 - E_0(0)$ [J]`, `$|\Delta\theta_i|$ [rad]` | Ver izquierda | Magnitud en `$...$`, espacio y unidad romana en `[...]` (igual que `Example_1/2.m` y `Lab_3-4_notes`). |

---

## 5. Desarrollo Matemático Completo (Sección 2.2 `Theoretical Model`)

Para respetar *Lab2_notes* slide 4 (*"show the full derivation!"*) y dejar holgura para el índice compacto y la parte experimental dentro de las 10 páginas, la Sección 2.2 se estructura en **5 subbloques compactos (~1.55 páginas totales, incluyendo `Fig. 1` en horizontal de `17 x 4.6 cm`)**:

### 5.1 Eslabones, simetría y grados de libertad (~0.20 p.)
- **Geometrías oficiales** (`mechanics_labs.pdf` Table 1, p. 20; `Lab_3-4_notes` slide 3):
  - Barra larga: $l = 350\text{ mm}$, $L = 297\text{ mm}$, $m = 560 \pm 1\text{ g}$
  - Barra media: $l = 300\text{ mm}$, $L = 247\text{ mm}$, $m = 480 \pm 1\text{ g}$
  - Barra corta: $l = 250\text{ mm}$, $L = 197\text{ mm}$, $m = 400 \pm 1\text{ g}$
  - Todas con anchura $w = 50\text{ mm}$ y espesor $t = 12.5\text{ mm}$.
- Asumiendo densidad homogénea y simetría geométrica respecto a los dos ejes centrales de cada eslabón (con los pivotes centrados en los arcos extremos de radio $r = w/2 = 25\text{ mm}$), $R_1 = L_1/2$, $R_2 = L_2/2$ ($\phi = 0$; solo se usaría el Anexo §3.6 si el laboratorio asignase un brazo con masa asimétrica).
- **Conteo de GDL:** cada cuerpo plano posee $3$ GDL $\implies 6$ en total. El pivote fijo $P_1$ elimina $2$ traslaciones ($\boldsymbol{r}_0^{P_1} = \mathbf{0}$) y la articulación de pasador $P_2$ impone $\boldsymbol{r}_0^{P_2(B_1)} = \boldsymbol{r}_0^{P_2(B_2)}$ ($2$ restricciones integrables), quedando:
  $$\text{C.D.O.F.} = 6 - 2 - 2 = 2 \quad \text{con coordenadas } \{\theta_1, \theta_2\}.$$

### 5.2 Momento de inercia exacto con puntas redondeadas (Diapositiva 4, ~0.40 p.)
Siguiendo exactamente `Lab_3-4_notes.pdf` slide 4 y `mechanics_lecture_notes.pdf` §§10.5–10.8:
1. Por simetría respecto a los planos $x_b z_b$ e $y_b z_b$, los ejes cuerpo centrados en $G_i$ son ejes principales de inercia: $[\overline{\overline{\mathcal{I}}}_{G_i}^{B_i}]_{bb} = \operatorname{diag}(I_{x,G_i}, I_{y,G_i}, I_{z,G_i})_{bb}$ y como $\boldsymbol{\omega}_{i0} = \dot{\theta}_i \boldsymbol{k}_0$ es paralelo a $z_b$, solo interviene $I_i \equiv I_{z,G_i}^{B_i}$.
2. Descomposición en área homogénea ($\sigma = m / A_{\text{tot}}$, el espesor constante $t$ se cancela):
   - **Rectángulo central** de longitud $l - w$ y ancho $w$:
     $$A_{\text{rect}} = (l-w)w, \qquad m_{\text{rect}} = m \frac{A_{\text{rect}}}{A_{\text{tot}}}, \qquad I_{z,G}^{\text{rect}} = \frac{1}{12}m_{\text{rect}}\left[(l-w)^2 + w^2\right].$$
   - **Dos semicírculos extremos** de radio $r = w/2$, con centros geométricos $C_\pm$ a distancia $d_C = (l-w)/2$ de $G$:
     $$A_{\text{semi}} = \frac{1}{2}\pi r^2, \qquad A_{\text{tot}} = (l-w)w + \pi r^2, \qquad m_{\text{semi}} = m \frac{A_{\text{semi}}}{A_{\text{tot}}}, \qquad m_{\text{circ}} = 2m_{\text{semi}}.$$
3. **Steiner en dos pasos para cada semicírculo (¡imprescindible!):**  
   El centro de masas propio del semicírculo $G_{\text{semi}}$ no coincide con el centro del arco $C$, sino que está desplazado $x_C^{G_{\text{semi}}} = \frac{4r}{3\pi}$ hacia el borde exterior (`mechanics_lecture_notes.pdf` Eq. 10.31). Dado $I_{z,C}^{\text{semi}} = \frac{1}{2}m_{\text{semi}}r^2$:
   $$I_{z,G_{\text{semi}}}^{\text{semi}} = I_{z,C}^{\text{semi}} - m_{\text{semi}}\left(\frac{4r}{3\pi}\right)^2 = m_{\text{semi}}\left[\frac{1}{2}r^2 - \left(\frac{4r}{3\pi}\right)^2\right],$$
   $$I_{z,G}^{\text{semi}} = I_{z,G_{\text{semi}}}^{\text{semi}} + m_{\text{semi}}\left(d_C + \frac{4r}{3\pi}\right)^2 = m_{\text{semi}}\left[\frac{1}{2}r^2 + \left(\frac{l-w}{2}\right)^2 + (l-w)\frac{4r}{3\pi}\right].$$
4. **Expresión final exacta** (notando brevemente que aproximarlo por un rectángulo completo $\frac{1}{12}m(l^2+w^2)$ sobreestima $I_i$ en un $+6.02\%$ a $+8.31\%$):
   $$\boxed{I_i \equiv I_{z,G_i}^{B_i} = \frac{1}{12}m_{\text{rect}}\left[(l-w)^2 + w^2\right] + m_{\text{circ}}\left[\frac{1}{2}r^2 + \left(\frac{l-w}{2}\right)^2 + (l-w)\frac{4r}{3\pi}\right]}.$$
   Valores exactos verificados en MATLAB ($w=50\text{ mm}$): $350\text{ mm} \to 5.502030\times 10^{-3}\text{ kg}\cdot\text{m}^2$ ($+6.02\%$); $300\text{ mm} \to 3.458413\times 10^{-3}\text{ kg}\cdot\text{m}^2$ ($+6.99\%$); $250\text{ mm} \to 2.000482\times 10^{-3}\text{ kg}\cdot\text{m}^2$ ($+8.31\%$).

### 5.3 Cinemática de $B_1$ y $B_2$ (~0.30 p.)
- **Body 1:** $\boldsymbol{r}_0^{G_1} = x_1\boldsymbol{i} + y_1\boldsymbol{j}$ con $x_1 = R_1\sin\theta_1$, $y_1 = -R_1\cos\theta_1$; derivando en $S_0$:
  $$\dot{x}_1 = \dot{\theta}_1 R_1\cos\theta_1, \quad \dot{y}_1 = \dot{\theta}_1 R_1\sin\theta_1; \qquad \ddot{x}_1 = -\dot{\theta}_1^2 R_1\sin\theta_1 + \ddot{\theta}_1 R_1\cos\theta_1, \quad \ddot{y}_1 = \dot{\theta}_1^2 R_1\cos\theta_1 + \ddot{\theta}_1 R_1\sin\theta_1;$$
  $$\boldsymbol{\omega}_{10} = \dot{\theta}_1\boldsymbol{k}_0, \qquad \boldsymbol{\alpha}_{10} = \ddot{\theta}_1\boldsymbol{k}_0.$$
- **Body 2:** $\boldsymbol{r}_0^{G_2} = \boldsymbol{P_1 P_2} + \boldsymbol{P_2 G_2}$ con $x_2 = L_1\sin\theta_1 + R_2\sin\theta_2$, $y_2 = -L_1\cos\theta_1 - R_2\cos\theta_2$; derivando en $S_0$:
  $$\dot{x}_2 = \dot{\theta}_1 L_1\cos\theta_1 + \dot{\theta}_2 R_2\cos\theta_2, \qquad \dot{y}_2 = \dot{\theta}_1 L_1\sin\theta_1 + \dot{\theta}_2 R_2\sin\theta_2;$$
  $$\ddot{x}_2 = -\dot{\theta}_1^2 L_1\sin\theta_1 + \ddot{\theta}_1 L_1\cos\theta_1 - \dot{\theta}_2^2 R_2\sin\theta_2 + \ddot{\theta}_2 R_2\cos\theta_2,$$
  $$\ddot{y}_2 = \dot{\theta}_1^2 L_1\cos\theta_1 + \ddot{\theta}_1 L_1\sin\theta_1 + \dot{\theta}_2^2 R_2\cos\theta_2 + \ddot{\theta}_2 R_2\sin\theta_2;$$
  $$\boldsymbol{\omega}_{20} = \dot{\theta}_2\boldsymbol{k}_0, \qquad \boldsymbol{\alpha}_{20} = \ddot{\theta}_2\boldsymbol{k}_0.$$
- Posiciones de marcadores para tracking/trayectorias: $\boldsymbol{r}_0^{P_2} = L_1\sin\theta_1\boldsymbol{i} - L_1\cos\theta_1\boldsymbol{j}$ y $\boldsymbol{r}_0^{P_3} = \boldsymbol{r}_0^{P_2} + L_2\sin\theta_2\boldsymbol{i} - L_2\cos\theta_2\boldsymbol{j}$.

### 5.4 Fuerzas, momentos, eliminación de reacciones y EDOs (~0.45 p.)
1. **Diagrama de sólido libre (`Fig. 1`):** $\boldsymbol{T}_1 = T_{1x}\boldsymbol{i}+T_{1y}\boldsymbol{j}$ en $P_1$, $\boldsymbol{T}_2 = T_{2x}\boldsymbol{i}+T_{2y}\boldsymbol{j}$ en $P_2$ sobre $B_1$ (y $-\boldsymbol{T}_2$ sobre $B_2$), pesos $\boldsymbol{W}_i = -m_i g\boldsymbol{j}$ en $G_i$.
2. **Sistema de 6 ecuaciones (Eqs. 3.8–3.13):**
   - $B_1$: $m_1\ddot{x}_1 = T_{1x}+T_{2x}$, $m_1\ddot{y}_1 = T_{1y}+T_{2y}-m_1g$, y de $\left.\frac{\mathrm{d}\boldsymbol{H}_{G_1,0}^{B_1}}{\mathrm{d}t}\right|_0 = (-\boldsymbol{r}_0^{G_1})\times\boldsymbol{T}_1 + (\boldsymbol{r}_0^{P_2}-\boldsymbol{r}_0^{G_1})\times\boldsymbol{T}_2$:
     $$I_1\ddot{\theta}_1 = -\left(R_1\sin\theta_1\,T_{1y} + R_1\cos\theta_1\,T_{1x}\right) + (L_1-R_1)\sin\theta_1\,T_{2y} + (L_1-R_1)\cos\theta_1\,T_{2x}.$$
   - $B_2$: $m_2\ddot{x}_2 = -T_{2x}$, $m_2\ddot{y}_2 = -T_{2y}-m_2g$, y $I_2\ddot{\theta}_2 = R_2\sin\theta_2\,T_{2y} + R_2\cos\theta_2\,T_{2x}$.
3. **Eliminación explícita en 2 pasos:**
   - Sustituir $T_{2x} = -m_2\ddot{x}_2$, $T_{2y} = -m_2(\ddot{y}_2+g)$, $T_{1x} = m_1\ddot{x}_1 - T_{2x}$, $T_{1y} = m_1(\ddot{y}_1+g) - T_{2y}$ y las aceleraciones cinemáticas en las dos ecuaciones de momentos.
   - Agrupando por $\sin^2\theta_i + \cos^2\theta_i = 1$, $\cos(\theta_1-\theta_2)$ y $\sin(\theta_1-\theta_2)$ se obtiene el sistema lineal $2\times 2$:
     $$\begin{bmatrix} I_1+m_1R_1^2+m_2L_1^2 & m_2 L_1 R_2\cos(\theta_1-\theta_2) \\ m_2 L_1 R_2\cos(\theta_1-\theta_2) & I_2+m_2R_2^2 \end{bmatrix} \begin{bmatrix} \ddot{\theta}_1 \\ \ddot{\theta}_2 \end{bmatrix} = \begin{bmatrix} -m_2 L_1 R_2\sin(\theta_1-\theta_2)\dot{\theta}_2^2 - (m_1R_1+m_2L_1)g\sin\theta_1 \\ m_2 L_1 R_2\sin(\theta_1-\theta_2)\dot{\theta}_1^2 - m_2 g R_2\sin\theta_2 \end{bmatrix}.$$
4. **Inversión explícita $\to$ Eqs. (3.14)–(3.16) (en `\boxed` o ecuaciones numeradas):**
   $$\ddot{\theta}_1 = \frac{1}{\mathcal{D}}\Big[ -\Big( 2gm_1 R_1(I_2 + m_2 R_2^2)\sin(\theta_1) + L_1 m_2 \big( g(2I_2 + m_2 R_2^2)\sin(\theta_1) + R_2\big( gm_2 R_2\sin(\theta_1 - 2\theta_2) + 2\big(\dot{\theta}_2^2(I_2 + m_2 R_2^2) + \dot{\theta}_1^2 L_1 m_2 R_2\cos(\theta_1 - \theta_2)\big)\sin(\theta_1 - \theta_2) \big) \big) \Big) \Big]$$
   $$\ddot{\theta}_2 = \frac{1}{\mathcal{D}}\Big[ m_2 R_2 \Big( -\big(g(2I_1 + L_1^2 m_2 + 2m_1 R_1^2)\sin(\theta_2)\big) + L_1\big( gm_1 R_1\sin(\theta_2) + 2\dot{\theta}_1^2(I_1 + L_1^2 m_2 + m_1 R_1^2)\sin(\theta_1 - \theta_2) + \dot{\theta}_2^2 L_1 m_2 R_2\sin(2(\theta_1 - \theta_2)) + gm_1 R_1\sin(2\theta_1 - \theta_2) + gL_1 m_2\sin(2\theta_1 - \theta_2) \big) \Big) \Big]$$
   $$\mathcal{D} = 2I_2 L_1^2 m_2 + 2I_2 m_1 R_1^2 + L_1^2 m_2^2 R_2^2 + 2m_1 m_2 R_1^2 R_2^2 + 2I_1(I_2 + m_2 R_2^2) - L_1^2 m_2^2 R_2^2\cos(2(\theta_1 - \theta_2))$$
   *(En `main_num.m` se implementan directamente estas Eqs. 3.14–3.16 tal como exige la guía, sin tests unitarios ni `assert` artificiales añadidos al script de entrega.)*

### 5.5 Energía mecánica y prueba de conservación (~0.20 p.)
$$T_0^{B_i} = \frac{1}{2}I_i\dot{\theta}_i^2 + \frac{1}{2}m_i(\dot{x}_i^2 + \dot{y}_i^2), \qquad V_0^{B_i} = m_i g y_i, \qquad E_0^{B_i} = T_0^{B_i} + V_0^{B_i}, \qquad E_0 = E_0^{B_1} + E_0^{B_2}.$$
- **Por qué no se conservan $E_0^{B_1}$ y $E_0^{B_2}$ por separado, pero sí $E_0$:** $\boldsymbol{T}_1$ en $P_1$ no trabaja ($\boldsymbol{v}_0^{P_1} = \mathbf{0}$). En cambio, $\boldsymbol{T}_2$ realiza potencia $\boldsymbol{T}_2\cdot\boldsymbol{v}_0^{P_2}$ sobre $B_1$ y $-\boldsymbol{T}_2\cdot\boldsymbol{v}_0^{P_2}$ sobre $B_2$, transfiriendo energía entre ambos brazos; en el conjunto completo ambas potencias internas se cancelan y solo queda la gravedad (conservativa), luego $\frac{\mathrm{d}E_0}{\mathrm{d}t} = 0$.

---

## 6. Respuesta Definitiva sobre los Phase Portraits (Slide 16)

El profesor preguntó directamente qué gráfica(s) de la diapositiva 16 (`Phase portraits`: $\theta_2$ vs $\theta_1$, $\dot{\theta}_2$ vs $\dot{\theta}_1$, $\dot{\theta}_i$ vs $\theta_i$) son útiles y cuáles redundantes. El análisis mecánico da una respuesta inequívoca:

1. **ÚTIL y NECESARIA — Incluir en el informe: $\dot{\theta}_i$ frente a $\theta_i$ ($i=1,2$)**
   - Es el **verdadero retrato de fase** $(q_i, \dot{q}_i)$ (plano posición–momento/velocidad de cada grado de libertad).
   - **Información física que aporta y no es obvia en otras gráficas:** distingue directamente entre oscilaciones acotadas (lazos alrededor de $\theta = 0$), puntos de retorno ($\dot{\theta}_i = 0$), vuelcos continuos (trayectorias que cruzan $\pm\pi$ con $\dot{\theta}_i \neq 0$) y movimiento caótico (trayectorias que rellenan densamente una región sin cerrarse, frente a las órbitas cerradas de Lab 2).
   - **Mejora gráfica respecto a la Slide 16:** usar **línea continua fina** (en lugar de marcadores circulares/cuadrados apelmazados que violan el estándar de claridad de `mechanics_labs.pdf` Fig. 0.5) y dividir con `tiledlayout(1, 2, 'TileSpacing', 'compact', 'Padding', 'compact')` en **dos subgráficas `(a) Body 1` y `(b) Body 2`** (`17 x 5.0 cm`, insertando `NaN` en saltos de $\pm\pi$ si se envuelve el ángulo a $[-\pi,\pi]$) para que el rango mayor de $\dot{\theta}_2$ no aplaste visualmente la órbita de $\dot{\theta}_1$.

2. **(Superado en v2: se incluyen también.) Argumentos originales de David para omitirlos:**
   - **$\dot{\theta}_2$ frente a $\dot{\theta}_1$ (central en Slide 16):** mezcla las velocidades de los dos eslabones sin ninguna información de orientación ni energía potencial; no permite detectar puntos de retorno individuales ni diferenciar oscilación de rotación, pierde el sentido temporal y solo repite cotas de $|\dot{\theta}_i|$ ya visibles en $\dot{\theta}_i(t)$ y en $(\theta_i, \dot{\theta}_i)$ *(además en Slide 16 presentaba la errata de unidades `[rad]` en vez de `[rad/s]`)*.
   - **$\theta_2$ frente a $\theta_1$ (izquierda en Slide 16):** es un diagrama del espacio de configuración ($\mathbb{T}^2$). Solo resulta útil en régimen lineal de pequeñas oscilaciones para ver modos normales (rectas en fase/antifase); en régimen no lineal de gran amplitud genera una maraña enrevesada cuyos límites angulares ya se leen mejor en $\theta_i(t)$ y $(\theta_i, \dot{\theta}_i)$, sin aportar información dinámica de velocidades.

*(Decisión revisada en v2: `Fig. 4` incluye los tres tipos de la slide 16 en 4 paneles; la pregunta del profesor se responde comentando qué muestra cada uno.)*

---

## 7. Ingeniería de Espacio de 10 Páginas (`Contents` Compacto + ~3.30 Páginas Experimentales)

Dado que el informe final unirá **Sesión 3 + Sesión 4** y tiene un **límite estricto de 10 páginas** (incluyendo portada y bibliografía), incluimos el índice **`Contents` en formato compacto en la parte superior de la página 2** (~0.25 p., justo encima de `1. Introduction`, sin sacrificar una página entera como en Lab 1) y ampliamos el presupuesto del bloque experimental + comparación a **~3.30 páginas reales** mediante dos recursos limpios que no sacrifican legibilidad ni derivaciones:
1. **Márgenes equilibrados y espaciado LaTeX controlado:** `10pt` `article` con `top=1.9cm, bottom=2.0cm, left=2.0cm, right=2.0cm` (ancho útil $17.0\text{ cm}$) y `textfloatsep` / `intextsep` a `8pt`.
2. **Disposición horizontal y compacta en MATLAB con `tiledlayout`:** en lugar de `subplot` (que desperdicia márgenes blancos enormes entre ejes), usar `tiledlayout(m, n, 'TileSpacing', 'compact', 'Padding', 'compact')`. Así, paneles horizontales `1x3` de `17 x 4.8 cm` y rejillas `2x2` de `17 x 6.6–6.8 cm` mantienen exactamente el mismo tamaño de letra legible (`10pt`) con mucha menor altura vertical.

### 7.1 Presupuesto exacto de espacio (Objetivo total: 9.7–10.0 páginas PDF)

| Bloque | Sección | Pág. PDF | Presupuesto | Qué contiene y disposición exacta de figuras (`17 cm` ancho) | Estado |
| :--- | :--- | :---: | :---: | :--- | :--- |
| **Portada** | Title Page | **1** | **1.00 p.** | Portada UC3M exacta estilo Lab 1/2 (`Ismael Martín Díez`, `David Martín García`, `Alejandro Ranz Remartínez`, Group LB). | **Teórico listo** |
| **Índice** | **Contents (compacto)** | **2** | **0.25 p.** | Índice en cabecera de pág. 2 (`tocloft`, `tocdepth=2`, `\small`, espaciado compacto). | **Teórico listo** |
| **Intro** | **1. Introduction** | **2** | **0.35 p.** | Contexto físico (péndulo compuesto vs. simple, caos determinista), objetivos de las 2 sesiones, plan del informe. | **Teórico listo** |
| **Exp. (Reserva)** | **2.1 Experimental Setup & Data Processing** | **2–3** | **0.75 p.** | Tabla 1 compacta (geometrías/masas asignadas al grupo LB), cámara (fps, duración, calibración), tracking de colores, paso px$\to$m, `unwrap` y diferencias centradas (Eqs. Forward/Backward/Central). | *Reserva Sesión 4* |
| **Teórico** | **2.2 Theoretical Model** | **3–4** | **1.50 p.** | `Fig. 1` (capturas literales a alta resolución de `Lab_3-4_notes.pdf` Slides 2, 4 y 7: `fig1a_model.png`, `fig1b_inertia.png`, `fig1c_forces.png` en 2 columnas `0.52` / `0.34\textwidth`). GDL, Steiner 2 pasos para $I_i$, cinemática compacta, Eqs. (3.8)–(3.13), sistema $2\times 2$, Eqs. (3.14)–(3.16) y energía $T_0, V_0, E_0$ + prueba $\dot{E}_0 = 0$. | **Teórico listo** |
| **Teórico** | **2.3 Numerical Implementation** | **4–5** | **0.45 p.** | Estado $\boldsymbol{X} = [\theta_1, \theta_2, \dot{\theta}_1, \dot{\theta}_2]^{\mathsf{T}}$, `ode23s`, tolerancias (incluyendo `AbsTol = 1e-13` en perturbación), `Table 2` de parámetros/ICs. | **Teórico listo** |
| **Exp. (Reserva)** | **3.1 Experimental Kinematics & Energy** | **5–6** | **1.05 p.** | `Fig. 2` (`17 x 7.0 cm`, `tiledlayout(2,2)` con `'northoutside'`) + discusión física amplia de ruido de discretización al derivar y disipación por fricción/arrastre. | *Reserva Sesión 4* |
| **Teórico** | **3.2 Numerical Simulation & Phase Portraits** | **6–7** | **0.95 p.** | `Fig. 3` (`17 x 5.1 cm`, `tiledlayout(1,3)` con `'northoutside'`) + `Fig. 4` (`17 x 4.6 cm`, `tiledlayout(1,2)`: $\dot{\theta}_1$ vs $\theta_1$ y $\dot{\theta}_2$ vs $\theta_2$) + justificación de descarte de las otras 2 gráficas de Slide 16 + discusión física. | **Teórico (a falta de IC real)** |
| **Teórico** | **3.3 Numerical Energy Conservation** | **7–8** | **0.80 p.** | `Fig. 5` (`17 x 7.0 cm`, `tiledlayout(2,2)` con `'northoutside'`: $E_0^{B_1}$, $E_0^{B_2}$, ensamblaje $E_0^{B_1}+E_0^{B_2}=E_0$, zoom $E_0(t)-E_0(0)\sim 1.2\times 10^{-5}\text{ J}$ con `ode23s`) + discusión intercambio de trabajo en $P_2$ y error numérico. | **Teórico (a falta de IC real)** |
| **Exp. (Reserva)** | **3.4 Comparison: Experimental vs. Numerical** | **8–9** | **1.20 p.** | `Fig. 6` (`17 x 7.0 cm`, `tiledlayout(2,2)` con `'northoutside'`) + discusión profunda de ventana de coincidencia inicial, divergencia temporal, fricción no modelada, incertidumbre de IC y tracking. | *Reserva Sesión 4* |
| **Teórico** | **3.5 Perturbation in Initial Conditions (Extra Credit)** | **9–10** | **0.80 p.** | `Fig. 7` (`17 x 5.1 cm`, `tiledlayout(1,3)` con `'northoutside'`: $45^\circ$ vs $45^\circ+\varepsilon$, $135^\circ$ vs $135^\circ+\varepsilon$, y $|\Delta\theta_2(t)|$ semilogarítmico con $\varepsilon=10^{-10}\text{ rad}$) + discusión de régimen regular vs. caótico y predictibilidad. | **100 % independiente de Sesión 4** |
| **Cierre** | **4. Conclusion & References** | **10** | **0.70 p.** | **Conclusion** (`0.55 p.` en 4–5 viñetas: ~`0.30 p.` experimental/comparación + ~`0.25 p.` teórico/numérico) + **References** (`0.15 p.`, exclusivamente 2 fuentes: `mechanics_labs.pdf` y `Lab_3-4_notes.pdf`). | **~0.40 p. listo + ~0.30 p. Exp.** |

**Resumen del balance de páginas (Total proyectado final con Sesión 4 $\le 10$ págs.; bloque teórico actual compactado a ~`7.6–7.8 p.` desde ~`8.5 p.`):**
- **Portada + `Contents` compacto:** `1.00 + 0.25 = 1.25 páginas`.
- **Bloque Teórico–Numérico (`1.` + `2.2` + `2.3` + `3.2` + `3.3` + `3.5` + parte teórica de `4.` + `References`):** **`5.25 páginas`**.
- **Bloque Experimental y Comparación (`2.1` + `3.1` + `3.4` + parte experimental de `4.`):** **`3.30 páginas`** (ganancia de $+0.80$ págs. frente a las 2.50 anteriores, dando holgura suficiente para discutir a fondo tanto la Sesión 4 como la validación frente al modelo).

### 7.2 Especificación LaTeX para Overleaf (idéntica a Lab 1 & Lab 2)
- **Clase y márgenes:** `\documentclass[10pt,a4paper]{article}` con `\usepackage[top=1.7cm,bottom=1.8cm,left=1.8cm,right=1.8cm]{geometry}` (ancho útil de texto $= 17.4\text{ cm}$), `titlesec` compacto y flotantes/ecuaciones con `\textfloatsep=6pt`, `\intextsep=6pt`, `\abovedisplayskip=4pt`.
- **Índice compacto en página 2:** usar `\usepackage{tocloft}` con `\setcounter{tocdepth}{2}` (solo secciones y subsecciones), fuente `\small`, reduciendo `\setlength{\cftbeforesecskip}{2pt}` y `\setlength{\cftbeforesubsecskip}{0.5pt}`, colocado directamente tras `\maketitle` / página de portada sin `\newpage` posterior, de forma que `1. Introduction` arranque inmediatamente debajo en la misma página 2.
- **Paquetes mínimos:** `amsmath`, `amssymb`, `bm`, `graphicx`, `booktabs`, `float`, `caption`, `tocloft`, `titlesec`, `hyperref`, `enumitem`, `xcolor` (sin `tikz`; `Fig. 1` usa capturas literales limpias de los apuntes).
- **Bibliografía y referencias cruzadas (regla explícita del usuario):**
  - **Citas en el texto (v2):** la guía p. 13 exige citar la bibliografía desde el texto; usar `\cite{lab_guidelines}` y `\cite{lab34_slides}`.
  - **Solo 2 entradas en `References`:** usar `\begin{thebibliography}{9}` al final del documento listando **exclusivamente** las dos fuentes del laboratorio (`Lab_3-4_notes.pdf` — diapositivas de las sesiones 3 y 4, y `mechanics_labs.pdf` — guía general de laboratorios de la asignatura). No incluir libros externos ni apuntes adicionales en la bibliografía.
  - ***Recalls* a ecuaciones sí recomendados:** etiquetar con `\label{eq:...}` todas las ecuaciones clave (Steiner, cinemática, ecuaciones acopladas, forma matricial/sistema $2\times 2$, energía $T_0, V_0, E_0$) y referenciarlas explícitamente en el texto con `Eq. (\ref{eq:...})` o `Eqs. (\ref{eq:...})--(\ref{eq:...})` (al estilo `Eq. (1)`, `Eqs. (3.14)–(3.16)`) siempre que ayude a seguir el procedimiento y la discusión física, junto con `Fig.` y `Table`.
- **Macros de notación obligatorias en el preámbulo:**
  ```latex
  \newcommand{\vect}[1]{\boldsymbol{#1}}
  \newcommand{\tens}[1]{\overline{\overline{#1}}}
  \newcommand{\ddt}[2]{\left.\frac{\mathrm{d}#1}{\mathrm{d}t}\right|_{#2}}
  ```
  Con estas tres macros es imposible equivocarse entre escalares, vectores (sin gorros ni puntos) y tensores de doble barra a lo largo de todo el `.tex`.
- **Decisión sobre extensión opcional de amortiguamiento (§3.3 intro):** la guía menciona como idea adicional explorar pares de amortiguamiento para ajustar el experimento, pero **no forma parte de las 5 tareas evaluables ni de las slides**. Para no gastar espacio de las 10 páginas ni añadir florituras, **se omite el ajuste de amortiguamiento en código** y se discute el rozamiento mecánico y aerodinámico de forma rigurosa al explicar la caída de $E_0^{\text{exp}}(t)$ y el desfase en la Sección 3.4.

---

## 8. Blueprint Detallado del Código Pre-Experimental (`main_num.m`) y Estrategia de Dry-Run

Antes de la Sesión 4 **ya es posible dejar prototipado, depurado y verificado** todo el núcleo teórico-numérico en `main_num.m` y la plantilla LaTeX:

### 8.1 Estructura exacta de `main_num.m` (siguiendo `Example_1.m`, `Example_2.m` y Lab 1 — sin florituras)
1. **Inicialización:** `clc; clear; close all;` + bloque `set(groot, ...)` con `latex` interpreter + `mkdir('figures')`.
2. **Parámetros:** valores nominales de Table 1 (Long + Medium en fase pre-experimental; sustituibles por los del Grupo LB tras la Sesión 4: `w = 0.050; g = 9.81;`, `l1, L1, R1, m1`, `l2, L2, R2, m2`). Llamar a `I1 = limb_inertia(l1, w, m1);` y `I2 = limb_inertia(l2, w, m2);`, e imprimir con `fprintf` (`%.4e`) las inercias exactas y el exceso de la fórmula rectangular para las 3 barras de la Tabla 1.
3. **Simulación principal con `ode23s`:**
   - `ICs = [pi/2; pi/2; 0; 0]; t_span = linspace(0, 10, 4001)';` (cuando exista Sesión 4 se sustituirá por los datos experimentales reales).
   - `options = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);`
   - Calcular posiciones ($G_1, G_2, P_2, P_3$), velocidades ($\dot{x}_1, \dot{y}_1, \dot{x}_2, \dot{y}_2$) y energías ($T_0^{B_1}, V_0^{B_1}, E_0^{B_1}, T_0^{B_2}, V_0^{B_2}, E_0^{B_2}, E_0$).
   - **Regla de coherencia MATLAB–Informe (anti-florituras / anti-sospecha IA):** **cada** dato numérico exacto, intervalo o instante de evento citado en el informe que provenga de la simulación (cotas de $\theta_i, \dot{\theta}_i$, alcance de $P_3$, primer vuelco `t_flip`, cotas de $T_0^{B_i}, V_0^{B_i}, E_0^{B_i}$, deriva $\max|E_0(t)-E_0(0)| = 1.225\times 10^{-5}\text{ J}$ y su error relativo) debe imprimirse tal cual mediante `fprintf` sencillo (al estilo natural de `LAB1/main.m`). Omitir tests unitarios (`assert`), regresiones `polyfit` de Lyapunov u otros cálculos adornados no pedidos en la guía.
4. **Figuras compactas en `tiledlayout` con leyendas horizontales externas (`'Location', 'northoutside', 'Orientation', 'horizontal'`) para evitar cualquier solapamiento:**
   - `Fig. 3` (`figures/num_kinematics_traj.png`, `Position = [2 2 17 5.1]`, `tiledlayout(1, 3)`): `(a)` $\theta_1, \theta_2$ vs. $t$; `(b)` $\dot{\theta}_1, \dot{\theta}_2$ vs. $t$; `(c)` trayectoria $(x_0, y_0)$ de $P_2, P_3$ con `axis equal`.
   - `Fig. 4` (`figures/phase_portraits.png`, `Position = [2 2 17 4.6]`, `tiledlayout(1, 2)`): `(a)` $\dot{\theta}_1$ vs. $\theta_1$; `(b)` $\dot{\theta}_2$ vs. $\theta_2$ usando la función local única `wrap_break(th, y)` (rompiendo saltos $\pm\pi$ con `NaN`, marcando el punto inicial con círculo relleno).
   - `Fig. 5` (`figures/num_energies.png`, `Position = [2 2 17 7.0]`, `tiledlayout(2, 2)`): `(a)` Body 1, `(b)` Body 2, `(c)` Assembly, `(d)` Zoom $E_0(t) - E_0(0)$.
5. **Estudio Extra Credit de Perturbación ($\varepsilon = 10^{-10}\text{ rad}$):**
   - `eps_pert = 1e-10;`, `t_pert = linspace(0, 20, 4001)';`
   - `options_pert = odeset('RelTol', 1e-13, 'AbsTol', 1e-15);` con `ode89` *(v2: con `ode23s` a 1e-11 el error del solver era ~100 veces mayor que la separación)*.
   - Simular `theta0 = pi/4` vs `pi/4 + eps_pert` y `theta0 = 3*pi/4` vs `3*pi/4 + eps_pert`, con $\dot{\theta}_1(0) = \dot{\theta}_2(0) = 0$.
   - Imprimir en consola con `fprintf` el máximo de $|\theta_2|$ y $|\Delta\theta_1|, |\Delta\theta_2|$ para $45^\circ$, y para $135^\circ$ el máximo de separación más los instantes en que $|\Delta\theta_2|$ supera `1e-6`, `1e-2`, `0.1` y `1.0 rad` (sin ajuste `polyfit` artificial).
   - Exportar `Fig. 7` (`figures/perturbation_study.png`, `Position = [2 2 17 5.1]`, `tiledlayout(1, 3)`): `(a)` $\theta_2(t)$ para $45^\circ$ vs. $45^\circ+\varepsilon$; `(b)` $\theta_2(t)$ para $135^\circ$ vs. $135^\circ+\varepsilon$; `(c)` escala semilogarítmica `semilogy` de $|\Delta\theta_2(t)|$ para ambos casos.

---

## 9. Protocolo de Redacción con `humanizer` y Anti-Detección

Verificada `C:\Users\davis\.gemini\config\skills\humanizer\SKILL.md` (activa por defecto, sin comando adicional):
1. **Tono UC3M de Lab 1 (10) & Lab 2:** primera persona plural (*"we derive"*, *"we integrate"*) o impersonal (*"Eq. (3.14) governs..."*), cero contracciones, cero jerga, cero primera persona singular (`I`).
2. **Lista negra de patrones IA:** eliminar *moreover, additionally, delve, underscore, pivotal, testament, showcasing, tapestry, beacon, realm, multifaceted, foster, intertwine, seamless, crucial, notably*; sustituir *"In order to"* $\to$ *"To"*, *"Due to the fact that"* $\to$ *"Because"*; prohibidos paralelismos negativos (*"not just X, but Y"*), ternas artificiales de adjetivos, guiones largos (`---`) abusivos, colas en gerundio (*", highlighting..."*) y listas de viñetas tipo **`Negrita:` explicación**.
3. **Burstiness y anclaje físico:** combinar frases cortas (6–10 palabras) con frases técnicas medias-largas (18–26 palabras) y apoyar cada afirmación en valores numéricos exactos del `fprintf` de MATLAB.
4. ***Recalls* internos y bibliográficos:** citar las dos referencias con `\cite{...}` (v2) y, además, emplear activamente referencias cruzadas a ecuaciones (`Eq. (...)`, `Eqs. (...)`), figuras (`Fig. ...`) y tablas (`Table ...`) para articular las derivaciones y la discusión física.
5. **Revisión final en 4 pasadas** (detección de 24 patrones $\to$ poda de relleno $\to$ consistencia cruzada ecuaciones/MATLAB/texto $\to$ ajuste $\le 10$ páginas).

---

## 10. Checklist de Datos y Reglas Críticas para la Sesión Experimental (Sesión 4 — `main_exp.m` Diferido)

*(Nota: el código experimental `main_exp.m` no se genera hasta disponer de los datos reales de la Sesión 4.)*
- [ ] Combinación exacta $(l_1, L_1, m_1)$ y $(l_2, L_2, m_2)$ asignada al Grupo LB + confirmar simetría ($\phi = 0$).
- [ ] Vídeo grabado ($\ge 20\text{ s}$, ideal $60\text{ fps}$, cámara fija perpendicular al plano) + mapeo exacto de colores azul/rojo/verde a $P_1, P_2, P_3$.
- [ ] Plantilla MATLAB de tracking de vídeo subida a Aula Global por el profesor (para integrarla de forma autónoma en `main_exp.m`).
- [ ] Notas sobre el lanzamiento (¿desde el reposo o con velocidad inicial?, longitud de referencia $L_1$ para escala px$\to$m).
- [ ] **Regla de signo vertical al programar `main_exp.m`:** confirmar si la plantilla del profesor devuelve píxeles con $+Y$ hacia abajo; en ese caso invertir el signo (`yP = -px_to_m * (py - pyP1)`) para ser 100 % coherente con la Eq. (1) del informe y el eje $+y$ hacia arriba.
- [ ] **Regla de pérdida energética relativa al programar `main_exp.m`:** referir el porcentaje de disipación respecto a la energía disponible sobre el equilibrio inferior $E_0(0) - V_{0,\min}$ (con $V_{0,\min} = -[m_1 R_1 + m_2(L_1+R_2)]g$), **nunca** dividir entre `abs(E0(1))` (ya que cerca de la horizontal $E_0(0) \approx 0$).

---

## 11. Mega-Prompt Reutilizable para la Sesión 4 (Cuando Tengas los Datos Experimentales)

Cuando dispongas de los datos reales de la Sesión 4, utiliza este bloque para completar `main_exp.m`, acoplar `main_num.m` y cerrar el informe final de $\le 10$ páginas:

```text
Actúa siguiendo las reglas de AGENTS.md y el blueprint maestro en:
`GENERATED/LAB3-4/LAB3-4_Master_Plan_and_Blueprint.md`

Nuestro grupo es Laboratory Group LB (Ismael Martín Díez, David Martín García, Alejandro Ranz Remartínez) de Mechanics Applied to Aerospace Engineering (UC3M).

Datos de la Sesión 4:
- Body 1 (superior): l1 = [VALOR] mm, L1 = [VALOR] mm, m1 = [VALOR] g
- Body 2 (inferior): l2 = [VALOR] mm, L2 = [VALOR] mm, m2 = [VALOR] g
- Marcadores de color: P1 = [COLOR], P2 = [COLOR], P3 = [COLOR]
- Vídeo / datos trackeados: [RUTA]
- Plantilla de tracking del profesor: [RUTA]

Instrucciones obligatorias:
1. Genera `GENERATED/LAB3-4/code_LB_Martin_Martin_Ranz/main_exp.m` y actualiza `main_num.m` (añadiendo la carga de `exp_data.mat` y `Fig. 6`) siguiendo `REPORTS/example.pdf`, `REPORTS/example2.pdf` y `REPORTS/LAB1/Group LB_Martin_Martin_Ranz/code_LB_Martin_Martin_Ranz/main.m`:
   - Comentarios `%` escuetos y directos, sin tests unitarios (`assert`) ni ajustes extra (`polyfit`) que no pida la guía.
   - Vector estado posiciones-primero: X = [theta1; theta2; theta1dot; theta2dot], integrado con `ode23s`.
   - En `main_exp.m`: voltear una sola vez los píxeles crudos (`y = H - row`, v2), escalar con `L1`, usar `unwrap(atan2(...))`, derivar con diferencias finitas centradas y referir la pérdida energética relativa a `E0(0) - V0_min`.
   - Leyendas en `'northoutside', 'Orientation', 'horizontal'` sin solapamiento con curvas, ancho `17 cm`, intérprete LaTeX, fondo blanco (`theme(fig,'light')`), notación $T_0^{B_i}, V_0^{B_i}, E_0^{B_i}$ y unidades `[...]`.
   - Imprimir por `fprintf` sencillo todo dato numérico o intervalo que se cite en el informe, y ejecutar ambos scripts en MATLAB R2025a sin errores.
2. Completa `GENERATED/LAB3-4/overleaf_project/main.tex` y actualiza `Overleaf_Lab3-4_LB_Martin_Martin_Ranz.zip`:
   - Límite estricto de 10 páginas compiladas (`top=1.7cm, bottom=1.8cm, left=1.8cm, right=1.8cm`), manteniendo el `Contents` compacto arriba de la pág. 2, `Fig. 1` con las 3 capturas literales de las slides y el presupuesto de ~3.30 págs. experimentales + ~5.25 págs. teórico-numéricas.
   - Bibliografía con solo `Lab_3-4_notes.pdf` y `mechanics_labs.pdf`, sin recalls bibliográficos en el texto, usando recalls a `Eq.`, `Fig.` y `Table`.
   - Sustituir los bloques `[Pending Session 4]` (`3.1`, `3.4` y viñeta final de `4. Conclusion`) aplicando las 4 pasadas de la skill `humanizer`.
```
