# SMF-OPENMM

Marco modular, matemáticamente verificado y acelerado en GPU para simular **campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular con OpenMM 8**.

Combina en un mismo `Context` de OpenMM:
1. **Fuerza de Lorentz dependiente de la velocidad** (**F**<sub>L</sub> = *q*(**v** × **B**)) mediante un `CustomIntegrator` simétrico **Boris–BAOAB** (`B-A-R-O-R-A-B`) con corrección de punto medio implícito sobre la variedad tangente de restricciones holonómicas (`SETTLE` / `SHAKE`) y preservación del pseudomomento (**K** = **P**<sub>CM</sub> − **d** × **B**).
2. **Anisotropía diamagnética conservativa** (*U*<sub>dia</sub> = −(1 / 2μ<sub>0</sub>) **B**<sup>T</sup> **χ**(**r**) **B**) para **proteínas** (enlaces peptídicos y anillos aromáticos según Babaei et al., 2017; Worcester, 1978) y **bicapas lipídicas** (Δχ < 0) mediante `CustomCompoundBondForce`.
3. **Fuerzas externas opcionales**: gradiente magnético de Kelvin (**F**<sub>grad</sub> = (χ<sub>v</sub> *V* / 2μ<sub>0</sub>) ∇(*B*<sup>2</sup>)) y campos eléctricos o de inducción de Faraday mediante `CustomExternalForce`.

---

## Cuadernos Interactivos (Google Colab)

| # | Cuaderno | Alcance y Validación | Abrir en Colab |
| :-: | :--- | :--- | :-: |
| **01** | [`Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb`](Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb) | Derivación de unidades CODATA, rotación exacta de Boris vs. amplificación 1 + (Ω Δ*t*)<sup>4</sup>/4 de Spreiter–Walter hasta 1 MT (NVE) y difusión anisotrópica exacta de Langevin *D*<sub>⊥</sub> = *D*<sub>0</sub> / (1 + κ<sup>2</sup>) (NVT). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb) |
| **02** | [`Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb`](Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb) | Agua explícita SPC/E + NaCl (invariancia de Bohr–van Leeuwen en *g*<sub>OO</sub>(*r*) y ⟨*T*<sub>kin</sub>⟩ = 300 K con `SETTLE`), efecto Hall iónico fuera de equilibrio (**E**<sub>*x*</sub> ⊥ **B**<sub>*z*</sub>) y transporte en nanoporo transmembrana (**B**<sub>⊥</sub> vs. **B**<sub>∥</sub>). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb) |
| **03** | [`Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb`](Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb) | Parámetros CGS verificados de Babaei et al. (2017 SI), validación analítica de energía *U*(θ), torque τ(θ) y Σ**F** = **0**, distribución de Boltzmann *P*(θ) y orden nemático *P*<sub>2</sub>(α). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb) |
| **04** | [`Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb`](Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb) | Péptido α-helicoidal atomístico (AMBER14 + GBn2, tensor 3 × 3 completo de Babaei, control Lorentz vs. Lorentz + Diamagnetismo), bicapa lipídica cooperativa (Δχ < 0) y diagrama Δ*E* / (*k*<sub>B</sub>*T*). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb) |
| **05** | [`Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb`](Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb) | Validación frente a Zhang et al. (2016, `PMC5173076`): dominio quinasa de EGFR (`PDB: 2GS6`, `pH 7.4`) desfasado respecto a **B** en caja explícita con agua `TIP3P` y `0.15 M NaCl` a `310.0 K`, régimen suprafisiológico acoplado (`Boris-BAOAB` + Babaei + torque cooperativo) y análisis estadístico en triplicados (*n* = 3 sin campo vs. *n* = 3 `SMF`, *p* = 4.26 × 10<sup>−5</sup>). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb) |

---

## Estructura del Repositorio

- `smf_openmm/`: paquete Python reutilizable (`lorentz.py`, `diamagnetism.py`, `mapping.py`, `external_fields.py`, `data/babaei_table_s1.json`).
- `tests/test_smf_openmm.py`: suite de verificación matemática y numérica (`pytest`, `10/10` validaciones analíticas, incluyendo protección IEEE-754 de precisión GPU `'mixed'`/`'double'` y cortes cristalográficos de cadena).
- `Colab/`: cuadernos `.ipynb` explicativos, aplicados y de validación experimental ejecutados con OpenMM 8.
- `docs/paper/`: artículo científico publicable en español en Typst (`10` páginas, ecuaciones numeradas, benchmark real de desempeño y bibliografía verificada de `23` referencias en `refs.bib`: [`articulo_smf_openmm.typ`](docs/paper/articulo_smf_openmm.typ) y [`articulo_smf_openmm.pdf`](docs/paper/articulo_smf_openmm.pdf)).
- `docs/book/`: libro universitario modular desde cero en Typst (`41` páginas, `4` partes, `10` capítulos, `3` apéndices con soluciones breves, glosario y matriz maestra de trazabilidad verificada por página, párrafo y línea, `6` diagramas didácticos Okabe–Ito: [`libro_smf_openmm.typ`](docs/book/libro_smf_openmm.typ) y [`libro_smf_openmm.pdf`](docs/book/libro_smf_openmm.pdf)).
- `docs/guide/`: guía técnica **línea por línea sin omisiones** de todos los módulos ([`GUIA_LINEA_POR_LINEA.md`](docs/guide/GUIA_LINEA_POR_LINEA.md)) y versión anterior Quarto + Typst ([`guia_formulas_codigo_smf_openmm.qmd`](docs/guide/guia_formulas_codigo_smf_openmm.qmd) y [`guia_formulas_codigo_smf_openmm.pdf`](docs/guide/guia_formulas_codigo_smf_openmm.pdf)).
- `docs/figures/`: figuras reales extraídas de los cuadernos ejecutados en OpenMM 8.6.1.
- `Paper/PDF/`: biblioteca de 22 artículos científicos y material suplementario de referencia.
- `Paper/MD/`: transcripciones de alta fidelidad (incluyendo [`pmc5173076.md`](Paper/MD/pmc5173076_egfr_smf/pmc5173076.md)), síntesis teórica ([`marco_teorico_implementacion_smf_openmm.md`](Paper/MD/marco_teorico_implementacion_smf_openmm.md)) y esquema PaperOrchestra.
- `LICENSE`, `CITATION.cff`, `.zenodo.json`: licencia MIT y metadatos de citación para PyPI y Zenodo.

## Instalación Rápida y Ejecución de Pruebas

```bash
pip install smf-openmm
# O en modo desarrollo desde el repositorio local:
pip install -e .
python3 -m pytest -v tests/test_smf_openmm.py
```

## Citación

DOI de archivo permanente en Zenodo: [https://doi.org/10.5281/zenodo.25809180](https://doi.org/10.5281/zenodo.25809180)