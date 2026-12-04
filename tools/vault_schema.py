"""The vault's frontmatter schema: one set of English keys for every note, and the migration to it.

    python tools/vault_schema.py            # dry run: how many notes would change, and how
    python tools/vault_schema.py --apply    # rewrite the frontmatter of every note in place
    python tools/vault_schema.py --check    # exit 1 when a note breaks the schema (also run by vault_lint)

Schema (every note): `type` (one of TYPES), `subject` (the canonical name of its folder), `tags`.
Optional shared keys: `unit` (number), `topic` (label), `title`, `sources` (scalar or list),
`difficulty` (1, 2 or 3), `prerequisites`, `summary` (one line, shown in the vault maps), `publish`.
Generator-specific keys (bank_id, id, pill, sim, points, ...) stay as they are.

Legacy keys are renamed: materia -> subject, tema -> topic, dificultad -> difficulty (1-3),
origen/fuente/fuentes/source/ground_truth -> sources, prerrequisitos -> prerequisites, tipo -> type.
A subject value that is not just a spelling of the canonical name is kept as `course_title`; a free-text
`type` is kept as `description`. Nothing is dropped. Line endings and the order of the other keys are kept.
Notes written by a generator (07 - Sources, the Fluid Mechanics CL and NS problems) get the schema from it.
"""
import argparse
import pathlib
import re
import sys

REPO = pathlib.Path(__file__).resolve().parents[1]
VAULT = REPO / "vault"

SUBJECT_OF = {
    "00": "Vault", "01": "Fluid Mechanics", "02": "Aerospace Materials I", "03": "Engineering Mechanics",
    "04": "Advanced Maths", "05": "Business Management", "06": "Repository",
}
SOURCES_SUBJECT = {"01": "Fluid Mechanics", "02": "Aerospace Materials I", "03": "Engineering Mechanics",
                   "04": "Advanced Maths", "05": "Business Management"}
TRIVIAL_SUBJECTS = {"", "general", "advanced mathematics", "mechanics", "fluids", "materials", "business"}
TYPES = ("moc", "map", "readme", "template", "topic", "concept", "problem", "problem-set", "solution-set",
         "quiz", "formula-sheet", "schedule", "exam-analysis", "lab", "practical", "rules", "log", "agent",
         "tool", "source", "sources-index")
LEGACY = ("materia", "tema", "dificultad", "origen", "fuente", "fuentes", "prerrequisitos", "tipo", "source",
          "ground_truth")
SOURCE_KEYS = ("origen", "fuente", "fuentes", "source", "ground_truth")
DIFFICULTY = {"1": 1, "easy": 1, "low": 1, "baja": 1, "2": 2, "medium": 2, "media": 2, "intermedia": 2,
              "baja-media": 2, "3": 3, "high": 3, "hard": 3, "alta": 3, "media-alta": 3, "medium-high": 3,
              "very high": 3, "expert": 3, "challenge": 3, "critical": 3}
TAGS_ES = {
    "problema-resuelto": "solved-problem", "problemas-resueltos": "solved-problems", "problema-examen": "exam-problem",
    "teoria": "theory", "concepto-clave": "key-concept", "leyes-de-conservacion": "conservation-laws",
    "flujo-viscoso": "viscous-flow", "energia": "energy", "momento-lineal": "linear-momentum",
    "analisis-dimensional": "dimensional-analysis", "teorema-pi": "pi-theorem", "semejanza-fisica": "physical-similarity",
    "cinematica": "kinematics", "wronskiano": "wronskian", "retrato-de-fase": "phase-portrait",
    "hidrostatica": "hydrostatics", "momento-angular": "angular-momentum", "sistemas-lineales": "linear-systems",
    "segundo-curso": "second-year", "succion": "suction", "lubricacion": "lubrication", "potencial": "potential",
    "autovalores-complejos": "complex-eigenvalues", "moc-tema": "moc-topic", "conduccion": "conduction",
    "flujo-anular": "annular-flow", "disipacion-viscosa": "viscous-dissipation",
    "aceleracion": "acceleration",
    "adimensionalizacion": "nondimensionalization",
    "aeroelasticidad": "aeroelasticity",
    "amortiguamiento": "damping",
    "amortiguamiento-critico": "critical-damping",
    "autovalores-reales": "real-eigenvalues",
    "balance-de-energia": "energy-balance",
    "balance-materia": "mass-balance",
    "cadena-de-jordan": "jordan-chain",
    "cadena-de-valor": "value-chain",
    "cadena-deslizante": "sliding-chain",
    "caida-libre": "free-fall",
    "cambio-de-base": "change-of-basis",
    "cambio-de-variable": "change-of-variable",
    "capa-de-liquido": "liquid-layer",
    "capa-limite": "boundary-layer",
    "capacidad-carga": "load-capacity",
    "capacidad-de-carga": "load-capacity",
    "cavidad-esferica": "spherical-cavity",
    "centro-de-presiones": "centre-of-pressure",
    "chorro": "jet",
    "cilindricas": "cylindrical-coordinates",
    "cilindros-coaxiales": "coaxial-cylinders",
    "circulacion": "circulation",
    "clasificacion": "classification",
    "clasificacion-variables": "variable-classification",
    "coeficientes-constantes": "constant-coefficients",
    "coeficientes-indeterminados": "undetermined-coefficients",
    "columna-de-liquido": "liquid-column",
    "comportamiento-asintotico": "asymptotic-behaviour",
    "compuerta": "gate",
    "condiciones-frontera": "boundary-conditions",
    "conservacion-energia": "energy-conservation",
    "construccion-de-matrices": "matrix-construction",
    "contabilidad": "accounting",
    "contraccion": "contraction",
    "coordenadas-esfericas": "spherical-coordinates",
    "cuña-giratoria": "rotating-wedge",
    "decaimiento": "decay",
    "decaimiento-radiactivo": "radioactive-decay",
    "deformacion": "deformation",
    "demostracion": "proof",
    "desacoplamiento": "decoupling",
    "diagonalizacion": "diagonalization",
    "dicotomia-wronskiano": "wronskian-dichotomy",
    "dimension-espacio-soluciones": "solution-space-dimension",
    "dinamica-atmosferica": "atmospheric-dynamics",
    "dinamica-cualitativa": "qualitative-dynamics",
    "dinamica-poblaciones": "population-dynamics",
    "economia": "economics",
    "ecuacion-bernoulli": "bernoulli-equation",
    "ecuacion-caracteristica": "characteristic-equation",
    "ecuacion-de-euler": "euler-equation",
    "ecuacion-diferencial": "differential-equation",
    "ecuacion-euler-cauchy": "euler-cauchy-equation",
    "ecuacion-inhomogenea": "inhomogeneous-equation",
    "ecuacion-logistica": "logistic-equation",
    "ecuaciones-exactas": "exact-equations",
    "ecuaciones-homogeneas": "homogeneous-equations",
    "ecuaciones-separables": "separable-equations",
    "edos-lineales": "linear-odes",
    "eficiencia": "efficiency",
    "elemento-fluido": "fluid-element",
    "empuje": "buoyancy",
    "energia-cinetica": "kinetic-energy",
    "enfriamiento-newton": "newton-cooling",
    "entorno-estrategico": "strategic-environment",
    "entorno-sectorial": "industry-environment",
    "esferas-concentricas": "concentric-spheres",
    "esfericas": "spherical-coordinates",
    "espirales": "spirals",
    "estabilidad-asintotica": "asymptotic-stability",
    "estabilidad-lineal": "linear-stability",
    "estancamiento": "stagnation",
    "estela": "wake",
    "estimacion-tiempo-muerte": "time-of-death-estimate",
    "estrategia": "strategy",
    "existencia-unicidad": "existence-uniqueness",
    "existencia-y-unicidad": "existence-uniqueness",
    "flotacion": "flotation",
    "flujo-casi-estacionario": "quasi-steady-flow",
    "flujo-de-poiseuille": "poiseuille-flow",
    "flujo-lento": "creeping-flow",
    "flujo-periodico": "periodic-flow",
    "flujo-radial": "radial-flow",
    "forma-canonica": "canonical-form",
    "forma-de-jordan": "jordan-form",
    "formas-diferenciales": "differential-forms",
    "formula-de-euler": "euler-formula",
    "formula-de-liouville": "liouville-formula",
    "fracciones-parciales": "partial-fractions",
    "fuente-puntual": "point-source",
    "fuerza-de-adhesion": "adhesion-force",
    "fuerza-y-momento": "force-and-moment",
    "funcion-de-corriente": "stream-function",
    "funcion-potencial": "potential-function",
    "funciones-hiperbolicas": "hyperbolic-functions",
    "gas-atrapado": "trapped-gas",
    "grado-aeroespacial": "aerospace-degree",
    "identidad-abel": "abel-identity",
    "identidad-de-abel": "abel-identity",
    "incompresibilidad": "incompressibility",
    "integracion-directa": "direct-integration",
    "integracion-sucesiva": "successive-integration",
    "ley-enfriamiento-newton": "newton-cooling-law",
    "limites-asintoticos": "asymptotic-limits",
    "linea-fluida": "fluid-line",
    "linealidad": "linearity",
    "linealizacion": "linearization",
    "matematicas-avanzadas": "advanced-maths",
    "matriz-nilpotente": "nilpotent-matrix",
    "mecanica-clasica": "classical-mechanics",
    "mecanica-fluidos": "fluid-mechanics",
    "mecanica-lagrangiana": "lagrangian-mechanics",
    "metodo-de-eliminacion": "elimination-method",
    "modelado": "modelling",
    "modelado-fisico": "physical-modelling",
    "modelado-termico": "thermal-modelling",
    "modelo-logistico": "logistic-model",
    "momentos": "moments",
    "movimiento-helicoidal": "helical-motion",
    "no-estacionario": "unsteady",
    "no-interseccion": "non-intersection",
    "operador-lineal": "linear-operator",
    "oscilaciones": "oscillations",
    "oscilaciones-armonicas": "harmonic-oscillations",
    "oscilaciones-forzadas": "forced-oscillations",
    "oscilador-amortiguado": "damped-oscillator",
    "oscilador-armonico": "harmonic-oscillator",
    "pelicula-comprimida": "squeeze-film",
    "pelicula-delgada": "thin-film",
    "pelicula-liquida": "liquid-film",
    "pequenas-oscilaciones": "small-oscillations",
    "perfil-parabolico": "parabolic-profile",
    "picard-confinamiento": "picard-confinement",
    "plano-de-fases": "phase-plane",
    "plano-inclinado": "inclined-plane",
    "porter-5-fuerzas": "porter-5-forces",
    "potencia": "power",
    "practica-laboratorio": "laboratory-practical",
    "presion": "pressure",
    "principio-superposicion": "superposition-principle",
    "propulsion": "propulsion",
    "proyecciones": "projections",
    "pulsaciones": "pulsations",
    "punto-de-remanso": "stagnation-point",
    "punto-de-silla": "saddle-point",
    "raices-repetidas": "repeated-roots",
    "reduccion-de-orden": "reduction-of-order",
    "reduccion-edo": "ode-reduction",
    "regla-de-la-cadena": "chain-rule",
    "resistencia": "drag",
    "edos-segundo-orden": "second-order-odes",
    "independencia-lineal": "linear-independence",
    "formulario": "formula-sheet",
    "prontuario": "formula-sheet",
    "edos-separables": "separable-odes",
    "edos-primer-orden": "first-order-odes",
    "sistemas": "systems",
    "formulas": "formulas",
    "factor-integrante-especial": "special-integrating-factor",
    "problema-valor-inicial": "initial-value-problem",
    "formula-euler": "euler-formula",
    "sistemas-autonomos": "autonomous-systems",
    "repaso-rapido": "quick-review",
    "sistemas-inhomogeneos": "inhomogeneous-systems",
    "problema-inverso": "inverse-problem",
    "guia-tema": "topic-guide",
    "edos": "odes",
    "finanzas-corporativas": "corporate-finance",
    "finanzas": "finance",
    "resistencia-lineal": "linear-drag",
    "resonancia": "resonance",
    "respuesta-en-frecuencia": "frequency-response",
    "rotacion": "rotation",
    "secador": "dryer",
    "simetria-esferica": "spherical-symmetry",
    "sobreamortiguado": "overdamped",
    "solucion-de-semejanza": "similarity-solution",
    "solucion-general": "general-solution",
    "solucion-particular": "particular-solution",
    "subamortiguado": "underdamped",
    "superficie-fluida": "fluid-surface",
    "superposicion": "superposition",
    "sustituciones-no-lineales": "nonlinear-substitutions",
    "teorema-liouville": "liouville-theorem",
    "teoria-fundamental": "fundamental-theory",
    "tiempo-duplicacion": "doubling-time",
    "transformacion-coordenadas": "coordinate-transformation",
    "transpiracion": "transpiration",
    "tridimensional": "three-dimensional",
    "trigonometria": "trigonometry",
    "tuberia": "pipe",
    "tuberia-vertical": "vertical-pipe",
    "tubo-corriente": "stream-tube",
    "unicidad": "uniqueness",
    "variacion-de-constantes": "variation-of-parameters",
    "variedad-invariante": "invariant-manifold",
    "velocidad-terminal": "terminal-velocity",
    "ventilador": "fan",
    "vida-media": "half-life",
    "viscosidad-variable": "variable-viscosity",
    "volumen-de-control-movil": "moving-control-volume",
    "vortice-burgers": "burgers-vortex",
    "vorticidad": "vorticity",
}
KEY_RE = re.compile(r"^([A-Za-z_][\w-]*)\s*:(.*)$")
FM_RE = re.compile(r"\A---[ \t]*\n(.*?\n)?---[ \t]*(\n|\Z)", re.S)
GENERATED = re.compile(r"^07 - Sources/")


def subject_for(rel):
    top = rel.split("/")[0][:2]
    if rel.startswith("07 - Sources/"):
        sub = rel.split("/")[1][:2] if rel.count("/") >= 2 else ""
        return SOURCES_SUBJECT.get(sub, "General")
    return SUBJECT_OF.get(top, "Vault")


def infer_type(rel, old_type="", tipo=""):
    stem = rel.rsplit("/", 1)[-1][:-3]
    low = stem.lower()
    if rel.startswith("07 - Sources/"):
        return "sources-index" if low.startswith("sources index") else "source"
    for prefix, typ in (("problem set - ", "problem-set"), ("solution set - ", "solution-set"), ("problem - ", "problem"),
                        ("quiz - ", "quiz"), ("concept - ", "concept"), ("formula sheet", "formula-sheet"),
                        ("schedule - ", "schedule"), ("exam analysis - ", "exam-analysis"), ("practical ", "practical"),
                        ("lab ", "lab"), ("lab - ", "lab"), ("rules - ", "rules"), ("log - ", "log"),
                        ("agent - ", "agent"), ("tool - ", "tool"), ("template - ", "template"),
                        ("map - ", "map"), ("readme", "readme")):
        if low.startswith(prefix):
            return typ
    if re.match(r"topic \d+", low):
        return "topic"
    if low.endswith(" moc") or low in ("master index", "vault map"):
        return "moc"
    if rel.startswith("Templates/"):
        return "template"
    for value in (old_type, tipo):
        v = value.strip().strip("\"'").lower()
        if v in TYPES:
            return v
        if v == "laboratorio":
            return "lab"
        if v == "progress":
            return "log"
    return "concept"


def _entries(fm):
    """[(key or None, [lines])]: a top-level key line and the lines that continue it."""
    out = []
    for line in fm.split("\n"):
        m = KEY_RE.match(line)
        if m:
            out.append([m.group(1), [line]])
        elif out:
            out[-1][1].append(line)
        else:
            out.append([None, [line]])
    return out


def _value(lines):
    first = KEY_RE.match(lines[0]).group(2).strip()
    first = re.sub(r"\s+#.*$", "", first) if not first.startswith(("\"", "'")) else first
    return first, lines[1:]


def _unquote(v):
    v = v.strip()
    return v[1:-1] if len(v) >= 2 and v[0] == v[-1] and v[0] in "\"'" else v


def _items(entry):
    """Values of a key as a list of raw scalars (a scalar, a [a, b] flow list or a block list)."""
    first, rest = _value(entry[1])
    if first.startswith("["):
        return [x.strip() for x in first.strip("[]").split(",") if x.strip()]
    if first:
        return [first]
    return [re.sub(r"^\s*-\s*", "", l) for l in rest if l.strip().startswith("-")]


def migrate_frontmatter(fm, rel):
    """Return the new frontmatter text (without the --- fences) for a note at vault-relative path rel."""
    entries = _entries(fm.rstrip("\n"))
    keys = {e[0]: e for e in entries if e[0]}
    bank = "bank_id" in keys
    canon = subject_for(rel)
    head, notes = [], []

    old_subject = ""
    for k in ("subject", "materia"):
        if k in keys:
            old_subject = old_subject or _unquote(_value(keys[k][1])[0])
    old_type = _unquote(_value(keys["type"][1])[0]) if "type" in keys else ""
    tipo = _unquote(_value(keys["tipo"][1])[0]) if "tipo" in keys else ""
    typ = infer_type(rel, old_type, tipo)
    head.append(f"type: {typ}")
    head.append(f"subject: {canon}")
    unit = None
    if "unit" not in keys:
        for k in ("tema", "topic"):
            if k in keys:
                m = re.match(r"(?:Topic|Unit|Tema|Chapter)?\s*0*(\d+)\b", _unquote(_value(keys[k][1])[0]), re.I)
                if m:
                    unit = int(m.group(1))
                    break
        if unit is None:
            m = re.match(r"Topic (\d+)\b", rel.rsplit("/", 1)[-1])
            unit = int(m.group(1)) if m else None
        if unit is not None:
            head.append(f"unit: {unit}")

    sources = [x for k in SOURCE_KEYS if k in keys for x in _items(keys[k])]
    sources_done = False
    out = []
    for key, lines in entries:
        if key in ("subject", "materia"):
            if key == "materia" and "subject" in keys:
                continue
            if old_subject.lower() not in TRIVIAL_SUBJECTS and old_subject != canon and "course_title" not in keys:
                out.append(f'course_title: "{old_subject}"')
            continue
        if key == "type":
            v = old_type.strip()
            if v and v.lower() not in TYPES:
                out.append(f'description: "{v}"' if "description" not in keys else lines[0].replace("type:", "type_note:", 1))
            continue
        if key == "tipo":
            continue
        if key == "tema":
            if "topic" in keys:
                out.append("unit_title:" + lines[0].split(":", 1)[1])
            else:
                out.append("topic:" + lines[0].split(":", 1)[1])
            out += lines[1:]
            continue
        if key == "dificultad" or (key == "difficulty" and not bank):
            if key == "dificultad" and "difficulty" in keys:
                continue
            raw = _unquote(_value(lines)[0]).lower()
            raw = raw.split("#")[0].strip()
            out.append(f"difficulty: {DIFFICULTY[raw]}" if raw in DIFFICULTY else "difficulty:" + lines[0].split(":", 1)[1])
            continue
        if key in SOURCE_KEYS:
            if sources_done:
                continue
            sources_done = True
            if sum(k in keys for k in SOURCE_KEYS) == 1:   # one source key: rename it, keep its form
                out.append("sources:" + lines[0].split(":", 1)[1])
                out += lines[1:]
            elif len(sources) == 1:
                out.append(f"sources: {sources[0]}")
            else:
                out.append("sources:")
                out += [f"  - {s}" for s in sources]
            continue
        if key == "prerrequisitos":
            out.append("prerequisites:" + lines[0].split(":", 1)[1])
            out += lines[1:]
            continue
        if key == "tags" and not bank:
            lines = [re.sub(r"(?<![\w-])([a-z][\w-]*)(?![\w-])", lambda m: TAGS_ES.get(m.group(1), m.group(1)), l)
                     if i or l.split(":", 1)[1].strip() else l for i, l in enumerate(lines)]
            lines[0] = "tags:" + re.sub(r"(?<![\w-])([a-z][\w-]*)(?![\w-])",
                                        lambda m: TAGS_ES.get(m.group(1), m.group(1)), lines[0].split(":", 1)[1])
        out += lines
    return "\n".join(head + out) + "\n"


def migrate_text(text, rel):
    crlf = "\r\n" in text
    t = text.replace("\r\n", "\n")
    m = FM_RE.match(t)
    if m:
        new = "---\n" + migrate_frontmatter(m.group(1) or "", rel) + "---" + m.group(2) + t[m.end():]
    else:
        new = "---\n" + migrate_frontmatter("tags: []", rel) + "---\n\n" + t
    return new.replace("\n", "\r\n") if crlf else new


def problems(text, rel):
    """Schema findings for one note: list of strings (empty when the note complies)."""
    m = FM_RE.match(text.replace("\r\n", "\n"))
    if not m:
        return ["no frontmatter"]
    keys = {}
    for k, lines in _entries((m.group(1) or "").rstrip("\n")):
        if k:
            keys[k] = _unquote(_value(lines)[0])
    out = []
    if keys.get("type") not in TYPES:
        out.append(f"type missing or not one of the schema types ({keys.get('type', '')!r})")
    if keys.get("subject") != subject_for(rel):
        out.append(f"subject must be {subject_for(rel)!r} (found {keys.get('subject', '')!r})")
    if "tags" not in keys:
        out.append("tags missing")
    legacy = [k for k in LEGACY if k in keys]
    if legacy:
        out.append("legacy keys: " + ", ".join(legacy))
    if "difficulty" in keys and "bank_id" not in keys and keys["difficulty"] not in ("1", "2", "3"):
        out.append(f"difficulty must be 1, 2 or 3 (found {keys['difficulty']!r})")
    return out


def iter_notes(vault=VAULT):
    for p in sorted(vault.rglob("*.md")):
        rel = p.relative_to(vault).as_posix()
        if rel.startswith((".obsidian/", "attachments/", "Templates/")) or "/.obsidian/" in rel:   # templates hold placeholders
            continue
        yield p, rel


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--vault", type=pathlib.Path, default=VAULT)
    a = ap.parse_args(argv)
    if a.check:
        bad = [(rel, p) for path, rel in iter_notes(a.vault)
               for p in problems(path.read_bytes().decode("utf-8"), rel)]
        for rel, p in bad:
            print(f"{rel}: {p}")
        print(f"vault_schema: {len(bad)} finding(s)")
        return 1 if bad else 0
    changed = 0
    for path, rel in iter_notes(a.vault):
        if GENERATED.match(rel):
            continue
        text = path.read_bytes().decode("utf-8")
        new = migrate_text(text, rel)
        if new != text:
            changed += 1
            if a.apply:
                path.write_bytes(new.encode("utf-8"))
    print(f"vault_schema: {changed} note(s) {'migrated' if a.apply else 'would change'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
