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

---

## Estructura del Repositorio

- `smf_openmm/`: paquete Python reutilizable (`lorentz.py`, `diamagnetism.py`, `external_fields.py`).
- `tests/test_smf_openmm.py`: suite de verificación matemática y numérica (`pytest`).
- `Colab/`: cuadernos `.ipynb` explicativos y aplicados ejecutados con OpenMM 8.
- `Paper/PDF/`: biblioteca de 22 artículos científicos y material suplementario de referencia.
- `Paper/MD/`: transcripciones de alta fidelidad, síntesis teórica ([`marco_teorico_implementacion_smf_openmm.md`](Paper/MD/marco_teorico_implementacion_smf_openmm.md)) y esquema PaperOrchestra.

## Instalación Rápida y Ejecución de Pruebas

```bash
pip install -e .
python3 -m pytest -v tests/test_smf_openmm.py
```