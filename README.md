# SMF-OPENMM

Marco modular, matemáticamente verificado y acelerado en GPU para simular **campos magnéticos estáticos e inhomogéneos en dinámica molecular biomolecular con OpenMM 8**.

Combina en un mismo `Context` de OpenMM:
1. **Fuerza de Lorentz dependiente de la velocidad** ($\mathbf{F}_L = q(\mathbf{v} \times \mathbf{B})$) mediante un `CustomIntegrator` simétrico **Boris–BAOAB** (`B-A-R-O-R-A-B`) con corrección de punto medio implícito sobre la variedad tangente de restricciones holonómicas (`SETTLE` / `SHAKE`) y preservación del pseudomomento ($\mathbf{K} = \mathbf{P}_{\text{CM}} - \mathbf{d}\times\mathbf{B}$).
2. **Anisotropía diamagnética conservativa** ($U_{\text{dia}} = -\frac{1}{2\mu_0}\mathbf{B}^T\boldsymbol{\chi}(\mathbf{r})\mathbf{B}$) para **proteínas** (enlaces peptídicos y anillos aromáticos según Babaei et al., 2017; Worcester, 1978) y **bicapas lipídicas** ($\Delta\chi < 0$) mediante `CustomCompoundBondForce`.
3. **Fuerzas externas opcionales**: gradiente magnético de Kelvin ($\mathbf{F}_{\text{grad}} = \frac{\chi_v V}{2\mu_0}\nabla(B^2)$) y campos eléctricos o de inducción de Faraday mediante `CustomExternalForce`.

---

## Cuadernos Interactivos (Google Colab)

| # | Cuaderno | Alcance y Validación | Abrir en Colab |
| :-: | :--- | :--- | :-: |
| **01** | [`Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb`](Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb) | Derivación de unidades CODATA, rotación exacta de Boris vs. amplificación $1 + \frac{1}{4}(\Omega\Delta t)^4$ de Spreiter–Walter hasta $1\ \mathrm{MT}$ (NVE) y difusión anisotrópica exacta de Langevin $D_\perp = D_0/(1+\kappa^2)$ (NVT). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/01_Lorentz_Fundamentos_y_Validacion_OpenMM.ipynb) |
| **02** | [`Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb`](Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb) | Agua explícita SPC/E + NaCl (invariancia de Bohr–van Leeuwen en $g_{\mathrm{OO}}(r)$ y $\langle T_{\text{kin}} \rangle = 300\ \mathrm{K}$ con `SETTLE`), efecto Hall iónico fuera de equilibrio ($\mathbf{E}_x \perp \mathbf{B}_z$) y transporte en nanoporo transmembrana ($\mathbf{B}_\perp$ vs. $\mathbf{B}_\parallel$). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/02_Lorentz_Aplicado_Agua_Electrolito_y_Nanoporo_OpenMM.ipynb) |
| **03** | [`Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb`](Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb) | Parámetros CGS verificados de Babaei et al. (2017 SI), validación analítica de energía $U(\theta)$, torque $\tau(\theta)$ y $\sum\mathbf{F}=\mathbf{0}$, distribución de Boltzmann $P(\theta)$ y orden nemático $P_2(\alpha)$. | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/03_Diamagnetismo_Fundamentos_y_Validacion_OpenMM.ipynb) |
| **04** | [`Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb`](Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb) | Péptido $\alpha$-helicoidal atomístico (AMBER14 + GBn2, tensor $3\times 3$ completo de Babaei, control Lorentz vs. Lorentz + Diamagnetismo), bicapa lipídica cooperativa ($\Delta\chi < 0$) y diagrama $\Delta E / (k_B T)$. | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/04_Diamagnetismo_Aplicado_Proteina_y_Bicapa_OpenMM.ipynb) |
| **05** | [`Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb`](Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb) | Validación frente a Zhang et al. (2016, `PMC5173076`): dominio quinasa de EGFR (`PDB: 2GS6`, `pH 7.4`) desfasado respecto a $\mathbf{B}$ en caja explícita con agua `TIP3P` y `0.15 M NaCl` a `310.0 K`, régimen suprafisiológico acoplado (`Boris-BAOAB` + Babaei + torque cooperativo) y análisis estadístico en triplicados ($n = 3$ sin campo vs. $n = 3$ `SMF`, $p = 4.26 \times 10^{-5}$). | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/camilotayac/SMF-OPENMM/blob/master/Colab/05_Validacion_Experimental_EGFR_PMC5173076_OpenMM.ipynb) |

---

## Estructura del Repositorio

- `smf_openmm/`: paquete Python reutilizable (`lorentz.py`, `diamagnetism.py`, `mapping.py`, `external_fields.py`, `data/babaei_table_s1.json`).
- `tests/test_smf_openmm.py`: suite de verificación matemática y numérica (`pytest`, `9/9` validaciones analíticas).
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