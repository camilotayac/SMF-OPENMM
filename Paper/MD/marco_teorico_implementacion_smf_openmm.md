# Implementación de campos magnéticos en dinámica molecular con OpenMM: leyes físicas, integradores numéricos y arquitectura metodológica

Este documento sintetiza los artículos transcritos en `Paper/MD/` junto con la literatura especializada incorporada en `Paper/PDF/`, siguiendo el flujo metodológico de PaperOrchestra. Su propósito es proporcionar el marco físico completo, las ecuaciones exactas, los integradores numéricos recomendados y la arquitectura de implementación en OpenMM 8 para simular sistemas biomoleculares, como agua, iones, proteínas y bicapas lipídicas, bajo campos magnéticos estáticos y variables.

---

## 1. Síntesis crítica de los artículos base del repositorio

### 1.1. Fuerza de Lorentz en GROMACS (Nieto-Giraldo et al.)
El estudio de Nieto-Giraldo, Rodas Rodríguez y Torres-Osorio incorpora un campo magnético estático y homogéneo $\mathbf{B} = B\hat{\mathbf{e}}_z$ en el integrador Velocity-Verlet de GROMACS mediante la aproximación de Spreiter y Walter (1999). La validación numérica reproduce trayectorias circulares y helicoidales de iones libres $\mathrm{Na}^+$ y $\mathrm{Cl}^-$ entre 80 kT y 1500 kT con radio y período inversamente proporcionales a $B$, una disminución progresiva del coeficiente de autodifusión del agua SPC/E entre 0 T y 10 T, y estabilidad conformacional de lisozima (PDB: 1AKI) hasta 10 kT.

Sin embargo, el análisis crítico revela tres limitaciones fundamentales que deben resolverse en `SMF-OPENMM`:
1. **Alcance físico incompleto**: el algoritmo únicamente integra la fuerza de Lorentz clásica sobre cargas parciales atómicas, omitiendo la anisotropía diamagnética de proteínas y membranas lipídicas, las fuerzas de gradiente magnético, las interacciones paramagnéticas y la inducción de Faraday.
2. **Inestabilidad numérica a campos intensos**: a 1 MT el sistema colapsa con desnaturalización y expansión de la caja debido al crecimiento artificial de la energía cinética. Este comportamiento es un artefacto conocido de los esquemas explícitos tipo Taylor cuando $\omega_c \Delta t$ crece, y se elimina mediante integradores que rotan la velocidad de forma exacta, como el algoritmo de Boris o el propagador exponencial de Magnus (Geiser y Riedel, 2014; Chambliss y Franklin, 2020; Peters et al., 2023).
3. **Ausencia de verificación del teorema de Bohr–van Leeuwen**: en dinámica molecular clásica en equilibrio térmico, una fuerza de Lorentz pura no realiza trabajo y no debe alterar la distribución de equilibrio ni la función de distribución radial (Hernández Velázquez et al., 2023).

### 1.2. Anisotropía diamagnética de proteínas de membrana (Babaei et al., 2017; Worcester, 1978)
Worcester (1978) demostró que la orientación magnética de proteínas fibrosas y de membrana surge de la suma coherente de la anisotropía diamagnética de los enlaces peptídicos planos alineados a lo largo de hélices $\alpha$ y láminas $\beta$. Babaei et al. (2017) generalizaron este formalismo para 628 proteínas de membrana mediante la transformación rotacional de los tensores locales de susceptibilidad diamagnética $\mathbf{K}$ de cada subunidad al marco global, según:

$$
[\boldsymbol{\chi}] = [\mathbf{Q}][\mathbf{K}][\mathbf{Q}^T], \qquad Q_{ij} = \cos(x_i, x'_j)
$$

Sus hallazgos clave para el diseño de `SMF-OPENMM` son:
1. **Resolución de subunidades**: aproximar la proteína únicamente por enlaces peptídicos subestima la anisotropía diamagnética de aminoácidos aromáticos, concretamente fenilalanina, tirosina, triptófano e histidina, por un factor de 6 a 17 debido a las corrientes de anillo $\pi$. Incluir enlaces peptídicos más anillos aromáticos, o idealmente subunidades de aminoácido completo con su orientación espacial real, es indispensable.
2. **Estructura terciaria y volumen**: las proteínas en barril $\beta$ con alta proporción de residuos aromáticos presentan mayor anisotropía diamagnética volumétrica que las proteínas de hélices $\alpha$. Los métodos basados solo en secuencia sobrestiman drásticamente $\Delta\chi$ al ignorar la cancelación geométrica entre subunidades.
3. **Naturaleza conservativa del potencial diamagnético**: a diferencia de la fuerza de Lorentz, la energía diamagnética depende exclusivamente de las coordenadas espaciales y orientaciones moleculares, lo que permite implementarla en OpenMM como una fuerza conservativa diferenciable.

---

## 2. Catálogo completo de leyes físicas y ecuaciones para MD en campos magnéticos

Además de la fuerza de Lorentz y la anisotropía diamagnética, existen otras cuatro leyes físicas que determinan si un campo magnético ejerce efectos mecánicos, dinámicos o termodinámicos sobre biomoléculas. La Tabla 1 resume su aplicabilidad en dinámica molecular clásica y su correspondencia en OpenMM.

### 2.1. Ley 1: Fuerza de Lorentz en iones y agua (y teorema de Bohr–van Leeuwen)
Toda partícula con carga parcial $q_i$, masa $m_i$ y velocidad $\mathbf{v}_i$ en un campo magnético $\mathbf{B}(\mathbf{r}_i, t)$ experimenta la fuerza de Lorentz:

$$
\mathbf{F}_{L,i} = q_i \left( \mathbf{v}_i \times \mathbf{B}(\mathbf{r}_i, t) \right)
$$

Para un campo homogéneo $\mathbf{B} = B\hat{\mathbf{e}}_z$, un ion libre describe una hélice con frecuencia ciclotrónica $\omega_c = q_i B / m_i$ y radio de Larmor $r_L = m_i v_\perp / (|q_i| B)$. Dado que $\mathbf{F}_{L,i} \cdot \mathbf{v}_i = 0$, la fuerza magnética no realiza trabajo ni cambia la energía cinética.

**Restricción termodinámica crítica, teorema de Bohr–van Leeuwen**: en mecánica estadística clásica, el cambio de variable en el momento canónico $\mathbf{p}_i \to \mathbf{p}_i - q_i \mathbf{A}(\mathbf{r}_i)$ elimina completamente el potencial vector $\mathbf{A}$ de la función de partición canónica (Hernández Velázquez et al., 2023). Por consiguiente, un campo magnético estático actuando **exclusivamente** mediante la fuerza de Lorentz clásica no modifica propiedades termodinámicas de equilibrio, como energía libre, estructura promedio o funciones de distribución radial. Sí modifica, en cambio, propiedades dinámicas y de transporte fuera de equilibrio, como la difusión perpendicular al campo $D_\perp$, la viscosidad transversal y la conductividad Hall en electrolitos.

### 2.2. Ley 2: Anisotropía diamagnética en proteínas y bicapas lipídicas
Las biomoléculas sin electrones desapareados responden a un campo magnético induciendo un momento dipolar magnético $\mathbf{m}_{\text{ind}} = \frac{1}{\mu_0}\boldsymbol{\chi}_{\text{mol}}\mathbf{B}$, donde $\boldsymbol{\chi}_{\text{mol}}$ es el tensor de susceptibilidad magnética molecular simétrico y negativo. La energía potencial diamagnética es:

$$
U_{\text{dia}}(\mathbf{r}) = -\frac{1}{2\mu_0} \mathbf{B}^T \boldsymbol{\chi}_{\text{mol}}(\mathbf{r}) \mathbf{B}
$$

El torque magnético que tiende a alinear la molécula hacia el eje de menor susceptibilidad diamagnética, es decir el eje con $\chi$ menos negativo, es:

$$
\boldsymbol{\tau}_{\text{dia}} = \mathbf{m}_{\text{ind}} \times \mathbf{B} = \frac{1}{\mu_0} \left( \boldsymbol{\chi}_{\text{mol}} \mathbf{B} \right) \times \mathbf{B}
$$

Para unidades con simetría axial, caracterizadas por un vector director unitario $\hat{\mathbf{n}}(\mathbf{r})$ y anisotropía $\Delta\chi = \chi_\parallel - \chi_\perp$, la energía dependiente del ángulo $\theta$ entre $\hat{\mathbf{n}}$ y $\mathbf{B}$ se simplifica a:

$$
U_{\text{dia}}(\theta) = -\frac{\Delta\chi \, B^2}{2\mu_0} \cos^2\theta = -\frac{\Delta\chi}{2\mu_0} \left( \hat{\mathbf{n}} \cdot \mathbf{B} \right)^2
$$

Con un torque restaurador $\tau(\theta) = -\frac{\partial U_{\text{dia}}}{\partial \theta} = -\frac{\Delta\chi B^2}{2\mu_0}\sin(2\theta)$. El signo de $\Delta\chi$ dicta la geometría de alineación en sistemas membrana-proteína (Worcester, 1978; Babaei et al., 2017; Hernando y Oliviero, 2020):
- **Hélices $\alpha$ proteicas**: poseen $\Delta\chi > 0$, por lo que su eje helicoidal tiende a alinearse **paralelo** a $\mathbf{B}$.
- **Cadenas acilo de fosfolípidos**: poseen $\Delta\chi < 0$, con valores típicos de $\Delta\chi_{\text{lípido}} \approx -10^{-28}\text{ a }-10^{-27}\text{ J}\cdot\text{T}^{-2}$ por molécula, por lo que las cadenas lipídicas tienden a alinearse **perpendiculares** a $\mathbf{B}$, haciendo que el plano de la bicapa se oriente paralelo al campo.
- **Anillos aromáticos**: presentan fuerte anisotropía negativa respecto a la normal del plano del anillo, orientando el plano del anillo paralelo a $\mathbf{B}$.
- **Condición energética frente al ruido térmico**: para un dominio o ensamblaje cooperativo de $N$ unidades con volumen molecular $V$, la barrera de alineación es $\Delta E = \frac{N V |\Delta\chi_v| B^2}{2\mu_0}$ (Babaei et al., 2017). La alineación espontánea supera la agitación térmica únicamente cuando $\Delta E \gtrsim k_B T$, lo cual requiere ensamblajes cooperativos grandes, como bicapas, microtúbulos o cristales 2D, o campos intensos del orden de varios teslas.

### 2.3. Ley 3: Fuerza de gradiente magnético o fuerza de Kelvin (campos no homogéneos)
Cuando el campo magnético varía espacialmente ($\nabla B \neq 0$), todo material diamagnético o paramagnético con susceptibilidad volumétrica $\chi_v$ y volumen $V$ experimenta una fuerza traslacional proporcional al gradiente de $B^2$ (Zablotskii et al., 2016; Hernando y Oliviero, 2020):

$$
\mathbf{F}_{\text{grad}}(\mathbf{r}) = -\nabla U_{\text{dia}} = \frac{\chi_v V}{2\mu_0} \nabla \left( |\mathbf{B}(\mathbf{r})|^2 \right) = \frac{\chi_v V}{\mu_0} \left( \mathbf{B} \cdot \nabla \right) \mathbf{B}
$$

En soluciones biológicas, la fuerza neta sobre una partícula o dominio inmerso en un medio con susceptibilidad $\chi_{\text{medio}}$ depende del contraste $\Delta\chi_v = \chi_{\text{partícula}} - \chi_{\text{medio}}$. Zablotskii et al. (2016) demostraron que gradientes elevados, del orden de $10^3\text{ a }10^6\text{ T}\cdot\text{m}^{-1}$, generan presiones magnéticas capaces de inducir deformaciones elásticas en membranas celulares, modificar el potencial de membrana y modular la probabilidad de apertura de canales iónicos mecanosensibles.

### 2.4. Ley 4: Interacción dipolar paramagnética y efecto Zeeman
Si el sistema contiene centros metálicos con electrones desapareados, como $\mathrm{Fe}^{2+}/\mathrm{Fe}^{3+}$ en proteínas hemo o ferritina, $\mathrm{Mn}^{2+}$, $\mathrm{Cu}^{2+}$, $\mathrm{Gd}^{3+}$, o etiquetas de espín nitróxido, existe un momento magnético permanente $\boldsymbol{\mu}$. Su energía potencial, torque y fuerza en un gradiente son:

$$
U_{\text{Zeeman}} = -\boldsymbol{\mu} \cdot \mathbf{B}, \qquad \boldsymbol{\tau}_{\text{para}} = \boldsymbol{\mu} \times \mathbf{B}, \qquad \mathbf{F}_{\text{para}} = \nabla (\boldsymbol{\mu} \cdot \mathbf{B})
$$

Como demostró cuantitativamente Meister (2016), para un único átomo paramagnético o un núcleo pequeño de ferritina en campos moderados de 0.1 T a 1 T, la energía de Zeeman es varios órdenes de magnitud inferior a $k_B T$, por lo que este término solo cobra relevancia mecánica en simulaciones MD cuando existen clústeres superparamagnéticos grandes o campos muy intensos.

### 2.5. Ley 5: Ley de inducción de Faraday (campos variables, rotatorios o pulsados)
Si el campo magnético depende del tiempo, $\mathbf{B} = \mathbf{B}(\mathbf{r}, t)$, las ecuaciones de Maxwell exigen un campo eléctrico inducido $\mathbf{E}_{\text{ind}}$ tal que:

$$
\nabla \times \mathbf{E}_{\text{ind}} = -\frac{\partial \mathbf{B}}{\partial t}
$$

Para un campo espacialmente uniforme dirigido en $z$ con variación temporal $B_z(t)$, una solución simétrica axialmente es $\mathbf{E}_{\text{ind}}(\mathbf{r}, t) = -\frac{1}{2} \dot{B}_z(t) (-y\hat{\mathbf{e}}_x + x\hat{\mathbf{e}}_y)$, que ejerce una fuerza eléctrica adicional $\mathbf{F}_{\text{ind},i} = q_i \mathbf{E}_{\text{ind}}(\mathbf{r}_i, t)$ sobre iones y dipolos de agua. Este término es nulo en campos estrictamente estáticos, pero imprescindible para modelar campos pulsados, alternos o rampas rápidas de encendido.

### 2.6. Ley 6: Límites de la dinámica molecular clásica, fuerza de Berry y mecanismo de pares radicalarios
En simulaciones *ab initio* en campos magnéticos (Peters et al., 2023), el movimiento nuclear acoplado al apantallamiento electrónico introduce una fuerza adicional dependiente de la velocidad denominada fuerza de Berry, $\mathbf{F}_{\text{Berry}} = \mathbf{A}_{\text{Berry}}(\mathbf{r}) \cdot \mathbf{v}$, que apantalla parcialmente la fuerza de Lorentz nuclear. Por otra parte, fenómenos de magnetorrecepción en campos débiles, como el campo geomagnético de $50\ \mu\text{T}$, operan mediante el mecanismo cuántico de pares radicalarios, gobernado por interacciones hiperfinas y transiciones singlete–triplete. Ninguno de estos dos efectos puede reproducirse únicamente con campos de fuerza clásicos, aunque la MD clásica en OpenMM sí provee las trayectorias conformacionales necesarias para calcular acoplamientos dipolares e hiperfinos dependientes del tiempo en simulaciones cuánticas posteriores.

### Tabla 1. Resumen de leyes físicas, dominios de aplicación e implementación en OpenMM 8

| Ley física | Ecuación principal | Especies objetivo | Tipo de fuerza | Implementación recomendada en OpenMM 8 |
| :--- | :--- | :--- | :--- | :--- |
| Fuerza de Lorentz | $\mathbf{F}_L = q(\mathbf{v} \times \mathbf{B})$ | Iones ($\mathrm{Na}^+$, $\mathrm{Cl}^-$, $\mathrm{Ca}^{2+}$) y agua | Dependiente de velocidad | `CustomIntegrator` (esquema Boris–BAOAB) |
| Anisotropía diamagnética | $U_{\text{dia}} = -\frac{1}{2\mu_0}\mathbf{B}^T\boldsymbol{\chi}(\mathbf{r})\mathbf{B}$ | Proteínas (peptídicos, aromáticos, hélices $\alpha$) y lípidos | Conservativa (orientación) | `CustomCompoundBondForce`, `CustomCentroidBondForce` o `TorchForce` |
| Gradiente magnético (Kelvin) | $\mathbf{F}_{\text{grad}} = \frac{\chi_v V}{2\mu_0}\nabla(B^2)$ | Bicapas, dominios proteicos y solvente en $\nabla B \neq 0$ | Conservativa (posición) | `CustomExternalForce` con $U(\mathbf{r}) = -\frac{\chi_i V_i}{2\mu_0}|\mathbf{B}(\mathbf{r})|^2$ |
| Interacción paramagnética (Zeeman) | $U_Z = -\boldsymbol{\mu}\cdot\mathbf{B}$ | Centros metálicos, radicales, nanopartículas | Conservativa (orientación/posición) | `CustomCompoundBondForce` o `CustomExternalForce` |
| Inducción de Faraday | $\nabla \times \mathbf{E}_{\text{ind}} = -\partial\mathbf{B}/\partial t$ | Iones y agua en campos pulsados o alternos | Dependiente del tiempo | `CustomExternalForce` con parámetro global dependiente de $t$ |
| Apantallamiento de Berry / Pares radicalarios | $\mathbf{F}_{\text{Berry}} = \mathbf{A}\cdot\mathbf{v}$ / $\hat{H}_{\text{espín}}$ | Núcleos en AIMD / criptocromos en campos débiles | Cuántica | Fuera de MD clásica (acoplamiento multiescala MD + dinámica de espín) |

---

## 3. Integradores numéricos para la fuerza de Lorentz en dinámica molecular

La elección del integrador es el factor más crítico para evitar artefactos numéricos como la explosión cinética observada por Nieto-Giraldo et al. a 1 MT.

1. **Spreiter y Walter (1999)**: expande en serie de Taylor el movimiento ciclotrónico dentro de Velocity-Verlet. Es preciso únicamente cuando $\omega_c \Delta t \ll 1$; para campos muy altos o pasos de tiempo estándar de 2 fs, viola la conservación de energía cinética y desestabiliza la simulación.
2. **Algoritmo de Boris (1970) y Boris–BAOAB** (Geiser y Riedel, 2014): descompone el paso de velocidad en medio impulso de fuerzas conservativas, una **rotación ortogonal exacta** de la velocidad alrededor de $\mathbf{B}$ mediante el vector $\mathbf{t} = \frac{q\Delta t}{2m}\mathbf{B}$ y $\mathbf{s} = \frac{2\mathbf{t}}{1 + |\mathbf{t}|^2}$, y el segundo medio impulso conservativo:

$$
\mathbf{v}^- = \mathbf{v}(t) + \frac{\Delta t}{2m}\mathbf{F}_{\text{cons}}(t)
$$

$$
\mathbf{v}' = \mathbf{v}^- + \mathbf{v}^- \times \mathbf{t}, \qquad \mathbf{v}^+ = \mathbf{v}^- + \mathbf{v}' \times \mathbf{s}
$$

$$
\mathbf{v}(t + \Delta t) = \mathbf{v}^+ + \frac{\Delta t}{2m}\mathbf{F}_{\text{cons}}(t + \Delta t)
$$

La rotación de Boris preserva exactamente $|\mathbf{v}^+| = |\mathbf{v}^-|$, conserva el volumen del espacio de fases, es reversible en el tiempo y permanece estable incluso para valores elevados de $\omega_c \Delta t$.
3. **Magnetic Velocity Verlet** (Chambliss y Franklin, 2020): extiende Velocity-Verlet para campos espacialmente inhomogéneos $\mathbf{B}(\mathbf{x})$, conservando tanto la energía cinética como el momento magnético adiabático mejor que Runge-Kutta de punto medio.
4. **Propagador Exponencial basado en Magnus (EXP)** (Peters et al., 2023): emplea la matriz exponencial exacta del operador de rotación magnética y converge simultáneamente al esquema de Spreiter–Walter en el límite $\omega_c \Delta t \to 0$ y al movimiento ciclotrónico exacto para cualquier intensidad de campo.
5. **Algoritmos simplécticos no canónicos explícitos y métodos exponenciales preservadores de energía** (He et al., 2015; Wang, 2018): mediante partición por operador en coordenadas no canónicas preservan el volumen del espacio de fases y la energía total en simulaciones de muy largo plazo, incluso en campos magnéticos intensos donde el momento magnético adiabático debe permanecer casi invariante.

### 3.1. Esquema recomendado para NVT en OpenMM: Boris–BAOAB
Para simulaciones biomoleculares en conjunto canónico NVT en OpenMM, la opción más robusta y eficiente en GPU es el esquema de partición simétrica **Boris–BAOAB**, que combina:
- **B**: medio paso de fuerzas conservativas, incluyendo fuerzas del campo de fuerza, diamagnéticas y de gradiente.
- **R (Boris)**: rotación exacta de velocidad por el campo magnético $\mathbf{B}$.
- **A**: medio paso de desplazamiento de posiciones.
- **O**: paso estocástico exacto del termostato de Langevin (proceso de Ornstein–Uhlenbeck).
- **A**: segundo medio paso de posiciones.
- **R (Boris)** y **B**: segunda rotación magnética y segundo medio paso de fuerzas conservativas.

### 3.2. Teoría estocástica Langevin–Lorentz, difusión anisotrópica y debate en soluciones acuosas
La ecuación de Langevin para una partícula cargada en un campo magnético $\mathbf{B}(\mathbf{r})$ es $m\dot{\mathbf{v}} = \mathbf{F}_{\text{cons}}(\mathbf{r}) - \gamma\mathbf{v} + q(\mathbf{v}\times\mathbf{B}(\mathbf{r})) + \sqrt{2\gamma k_B T}\,\boldsymbol{\xi}(t)$. Los desarrollos teóricos recientes en física estadística fuera de equilibrio establecen cuatro resultados esenciales para interpretar y validar simulaciones en `SMF-OPENMM`:
1. **Difusión anisotrópica exacta** (Abdoli, Vuijk et al., 2019): la fuerza de Lorentz reduce la difusión en el plano perpendicular al campo sin alterar la difusión paralela, según:

$$
D_\parallel = D_0, \qquad D_\perp = \frac{D_0}{1 + \kappa^2}, \qquad \kappa = \frac{qB}{\gamma} = \omega_c \tau_{\text{th}}
$$

   donde $\tau_{\text{th}} = m/\gamma$ es el tiempo de relajación térmica de la velocidad. Este resultado proporciona una referencia analítica exacta para validar el integrador Boris–BAOAB en solución.
2. **Límite sobreamortiguado y flujos rotacionales no difusivos** (Chun et al., 2018; Vuijk et al., 2019): en el límite de masa pequeña ($m \to 0$) con $\mathbf{B}(\mathbf{r})$ espacialmente variable, el límite sobreamortiguado correcto difiere del límite de alta fricción ($\gamma \to \infty$), introduce ruido efectivo no blanco y requiere un término de deriva adicional para preservar la distribución estacionaria de Boltzmann y evitar flujos espurios.
3. **Tasas de escape de Kramers y acoplamiento fuera de equilibrio** (Abdoli et al., 2023): un campo magnético estático por sí solo únicamente reescala el prefactor difusivo de la tasa de escape sobre una barrera potencial sin alterar la altura de la barrera. Únicamente cuando se combina con una fuerza no conservativa o flujo externo fuera de equilibrio se modifica la barrera efectiva.
4. **Soluciones acuosas en volumen frente a canales iónicos confinados**: en agua líquida en volumen a campos de laboratorio ($B \le 1\text{ T}$), la fuerza de Lorentz sobre cargas parciales es hasta ocho órdenes de magnitud menor que las fuerzas electrostáticas y térmicas instantáneas, lo que explica por qué en simulaciones bien convergidas de equilibrio los efectos en volumen son despreciables. En contraste, dentro de **canales iónicos de membrana** con radios nanométricos, la deflexión ciclotrónica de Lorentz puede incrementar la fricción efectiva entre los iones y las paredes del poro, reduciendo la conductancia del canal y modulando la excitabilidad neuronal (arXiv:2001.08256, 2020).

---

## 4. Arquitectura práctica de implementación en OpenMM 8

### 4.1. Conversión exacta a unidades internas de OpenMM
OpenMM trabaja en unidades base de longitud en $\mathrm{nm}$, tiempo en $\mathrm{ps}$, masa en $\mathrm{u}$ ($\mathrm{Da}$), carga en $e$, energía en $\mathrm{kJ}\cdot\mathrm{mol}^{-1}$ y fuerza en $\mathrm{kJ}\cdot\mathrm{mol}^{-1}\cdot\mathrm{nm}^{-1}$. En este sistema, la aceleración cumple exactamente $a\ [\mathrm{nm}\cdot\mathrm{ps}^{-2}] = F / m$ con factor unidad.

1. **Frecuencia ciclotrónica y parámetro de Boris**:
   Utilizando la constante de Faraday $F_A = e N_A = 96\ 485.33212\ \mathrm{C}\cdot\mathrm{mol}^{-1}$:

$$
\omega_c\ [\mathrm{ps}^{-1}] = 9.648533212 \times 10^{-5} \, \frac{q\ [e] \cdot B\ [\mathrm{T}]}{m\ [\mathrm{u}]}
$$

   Como verificación directa con la Tabla 1 de Nieto-Giraldo et al., para un ion $\mathrm{Na}^+$ con $q = +1\ e$, $m = 22.98977\ \mathrm{u}$ y $B = 80\ 000\ \mathrm{T}$, resulta $\omega_c = 0.33575\ \mathrm{ps}^{-1}$ y un período de rotación $T = 2\pi / \omega_c = 18.71\ \mathrm{ps}$, consistente con el valor reportado de 18 ps.

2. **Energía potencial diamagnética**:
   Para susceptibilidades molares expresadas en unidades SI ($\mathrm{m}^3\cdot\mathrm{mol}^{-1}$) o en unidades CGS ($\mathrm{cm}^3\cdot\mathrm{mol}^{-1}$, donde $\chi_{\text{SI}} = 4\pi \times 10^{-6}\chi_{\text{cgs}}$):

$$
U_{\text{dia}}\ [\mathrm{kJ}\cdot\mathrm{mol}^{-1}] = -397.887358 \, \chi_{\text{mol, SI}} \, B^2 = -5.0 \times 10^{-3} \, \chi_{\text{mol, cgs}} \, B^2
$$

### 4.2. Diseño modular en OpenMM 8 (`SMF-OPENMM`)

1. **Módulo A — Fuerza de Lorentz (`openmm.CustomIntegrator`)**:
   En OpenMM, las clases `Force` solo reciben posiciones $\mathbf{r}$, por lo que no pueden evaluar fuerzas dependientes de velocidad. Por tanto, la fuerza de Lorentz debe implementarse mediante un `CustomIntegrator` con una variable por grado de libertad (`addPerDofVariable("q", 0)`) inicializada con las cargas parciales extraídas del `NonbondedForce` del sistema, y variables globales `Bx`, `By`, `Bz` en teslas. El integrador ejecuta el algoritmo **Boris–BAOAB** directamente en GPU sin transferencias CPU–GPU.
2. **Módulo B — Anisotropía diamagnética en proteínas y lípidos (`CustomCompoundBondForce` o `TorchForce`)**:
   - **Nivel uniaxial rápido (`CustomCompoundBondForce`)**: para cada cadena acilo lipídica, plano peptídico o anillo aromático se define un vector director $\hat{\mathbf{n}}$ a partir de dos átomos extremos (o la normal $\mathbf{u} \times \mathbf{w}$ a partir de tres átomos del plano peptídico o del anillo aromático) y se añade la energía $U = -k_{\text{dia}} (\hat{\mathbf{n}} \cdot \hat{\mathbf{b}})^2$, donde $k_{\text{dia}} = \frac{\Delta\chi_{\text{mol}} B^2}{2\mu_0}$ en $\mathrm{kJ}\cdot\mathrm{mol}^{-1}$. OpenMM calcula analíticamente las derivadas $-\nabla_{\mathbf{r}_i} U$ en GPU, aplicando exactamente el torque diamagnético sin romper restricciones holonómicas como SHAKE o SETTLE.
   - **Nivel tensorial completo de Babaei et al. (`openmmtorch.TorchForce`, Eastman et al., 2024)**: cuando se requiere el tensor completo $[\boldsymbol{\chi}] = \sum_s \mathbf{Q}_s(\mathbf{r})\mathbf{K}_s\mathbf{Q}_s(\mathbf{r})^T$ para los 20 aminoácidos y lípidos simultáneamente, un módulo PyTorch compilado con TorchScript evalúa $U_{\text{dia}}(\mathbf{r}) = -\frac{1}{2\mu_0}\mathbf{B}^T\boldsymbol{\chi}(\mathbf{r})\mathbf{B}$ y PyTorch `autograd` provee fuerzas exactas por átomo de forma nativa en OpenMM 8.
3. **Módulo C — Gradiente magnético y campo inducido (`CustomExternalForce`)**:
   Para campos no homogéneos $\mathbf{B}(\mathbf{r})$, se añade un `CustomExternalForce` con energía $U(\mathbf{r}) = -\frac{\chi_i V_i}{2\mu_0} |\mathbf{B}(\mathbf{r})|^2$ parametrizada por partícula o grupo.

### 4.3. Protocolo de validación numérica sugerido
Antes de simular sistemas membrana-proteína complejos, `SMF-OPENMM` debe superar cuatro pruebas de verificación física:
1. **Ion libre ($\mathrm{Na}^+$ y $\mathrm{Cl}^-$ en NVE)**: verificar radio de Larmor $r_L$, período ciclotrónico $T = 2\pi/\omega_c$, sentido de giro dependiente del signo de $q$ y conservación exacta de la energía cinética incluso a $B = 1\ \mathrm{MT}$ (superando la inestabilidad reportada en Nieto-Giraldo et al.).
2. **Prueba de Bohr–van Leeuwen y difusión anisotrópica en electrolito y agua (NVT)**: confirmar que la fuerza de Lorentz sola preserva la función de distribución radial $g(r)$ y la energía potencial media dentro del error estadístico, y verificar la ley $D_\perp / D_\parallel = 1 / (1 + \kappa^2)$ en régimen de Langevin.
3. **Torque diamagnético en modelo mínimo**: verificar que una hélice $\alpha$ aislada ($\Delta\chi > 0$) y una cadena acilo lipídica ($\Delta\chi < 0$) se orientan respectivamente paralela y perpendicular a $\mathbf{B}$, reproduciendo la distribución de Boltzmann $P(\theta) \propto \sin\theta \exp[-U_{\text{dia}}(\theta)/(k_B T)]$.
4. **Sistema acoplado proteína de membrana + bicapa + agua + iones**: evaluar estabilidad térmica, presión semi-isotrópica, orden de cadenas lipídicas ($S_{CD}$), desviación cuadrática media (RMSD), conductancia iónica en poro y orientación respecto a $\mathbf{B}$ con y sin anisotropía diamagnética activada.

---

## 5. Comparativa de implementaciones en otros motores de dinámica molecular y herramientas multiescala

El ecosistema de simulación magnética se distribuye en cinco familias complementarias, resumidas en la Tabla 2.

### Tabla 2. Comparativa de implementaciones de campos magnéticos en motores de MD y software acoplado

| Plataforma / Motor | Física magnética implementada | Integrador / Solver | Fortalezas y limitaciones para biomoléculas | Referencia clave |
| :--- | :--- | :--- | :--- | :--- |
| **GROMACS (modificado)** | Fuerza de Lorentz homogénea sobre cargas parciales | Velocity-Verlet modificado (Spreiter–Walter) | Fácil integración con campos de fuerza biomoleculares, pero requiere recompilar C++, carece de diamagnetismo e inestable a 1 MT | Nieto-Giraldo et al. |
| **LAMMPS (`SPIN` package)** | Dinámica acoplada espín–red (SD-MD), intercambio $J(r_{ij})$, anisotropía de Néel, Zeeman | Integrador simpléctico Suzuki–Trotter para $(\mathbf{r}, \mathbf{p}, \mathbf{s})$ | Estándar para cristales magnéticos y materiales magnetoelásticos a gran escala; diseñado para espines atómicos en sólidos, no para biomembranas diamagnéticas | Nieves, Tranchida et al. (2021) |
| **ESPResSo** | Dipolos magnéticos rígidos o dinámicos (LLG), interacciones dipolo–dipolo de largo alcance (`P²NFFT`), campo externo | Langevin traslacional/rotacional + Landau–Lifshitz–Gilbert estocástico | Excelente para ferrofluidos, geles magnéticos y coloides superparamagnéticos con condiciones abiertas; orientación mesoscópica más que atomística proteica | Weeber et al. (2018) |
| **AIMD en campo magnético** | Fuerza de Lorentz nuclear + apantallamiento electrónico (fuerza de Berry) + orbitales de London (GIAO) | Propagador exponencial de Magnus (EXP) | Máximo rigor cuántico para moléculas pequeñas y cálculo de tensores $\boldsymbol{\chi}$; costo computacional prohibitivo para proteínas hidratadas | Peters, Tellgren y Helgaker (2023) |
| **MolSpin / Redes tensoriales** | Dinámica cuántica de espín de pares radicalarios (Zeeman, hiperfino, dipolar, intercambio) | Ecuación de Liouville–von Neumann / MPS / ecuación estocástica de Schrödinger | Explica magnetorrecepción en campos débiles ($\sim 50\ \mu\text{T}$) como criptocromos usando trayectorias MD como entrada; no retroalimenta fuerzas a la MD clásica | Hino, Frantzov, Kurashige y Antill (2025) |
| **OpenMM 8 (`SMF-OPENMM`)** | Fuerza de Lorentz + anisotropía diamagnética diferenciable + gradiente de Kelvin + Faraday | `CustomIntegrator` (Boris–BAOAB) + `CustomCompoundBondForce` / `TorchForce` en GPU | No requiere recompilar el motor C++, corre nativamente en GPU y unifica por primera vez Lorentz y diamagnetismo de proteínas y lípidos en MD biomolecular | Eastman et al. (2024); este diseño |

---

## 6. Referencias verificadas en `Paper/PDF/` (21 artículos)

1. Abdoli, I., Vuijk, H. D., Sommer, J.-U., Brader, J. M., y Sharma, A. (2019). Nondiffusive Fluxes in Brownian System with Lorentz Force. *arXiv preprint*, arXiv:1908.03101. Archivo: `vuijk-2019-lorentz-anisotropic-diffusion.pdf`.
2. Abdoli, I., Löwen, H., Sommer, J.-U., y Sharma, A. (2023). Tailoring the escape rate of a Brownian particle by combining a vortex flow with a magnetic field. *arXiv preprint*, arXiv:2301.00589. Archivo: `abdoli-2023-kramers-escape-magnetic-field.pdf`.
3. Anónimo (preprint IEEE). (2020). The Lorentz Force on Ions in Membrane Channels of Neurons as a Mechanism for Transcranial Static Magnetic Stimulation. *arXiv preprint*, arXiv:2001.08256. Archivo: `lorentz-force-ions-membrane-channels-2020.pdf`.
4. Babaei, M., Jones, I. C., Dayal, K., y Mauter, M. S. (2017). Computing the Diamagnetic Susceptibility and Diamagnetic Anisotropy of Membrane Proteins from Structural Subunits. *Journal of Chemical Theory and Computation*, 13(6), 2945–2953. DOI: `10.1021/acs.jctc.6b01251`. Archivo: `acs.jctc.6b01251.pdf`.
5. Chambliss, A., y Franklin, J. (2020). A Magnetic Velocity Verlet Method. *arXiv preprint*, arXiv:2008.11810. Archivo: `magnetic-velocity-verlet-2020.pdf`.
6. Chun, H.-M., Durang, X., y Noh, J. D. (2018). Emergence of Nonwhite Noise in Langevin Dynamics with Magnetic Lorentz Force. *arXiv preprint*, arXiv:1710.04676. Archivo: `chun-2018-langevin-lorentz-nonwhite-noise.pdf`.
7. Eastman, P., Galvelis, R., Peláez, R. P., Abreu, C. R. A., Farr, S. E., Gallicchio, E., et al. (2024). OpenMM 8: Molecular Dynamics Simulation with Machine Learning Potentials. *Journal of Physical Chemistry B*, 128(1), 109–116. arXiv:2310.03121. Archivo: `eastman-2024-openmm8.pdf`.
8. Geiser, J., y Riedel, F. (2014). Comparison of Integrators for Electromagnetic Particle in Cell Methods: Algorithms and Applications. *arXiv preprint*, arXiv:1411.0816. Archivo: `boris-integrators-comparison-2014.pdf`.
9. He, Y., Sun, Y., Zhou, Z., Liu, J., y Qin, H. (2015). Explicit non-canonical symplectic algorithms for charged particle dynamics. *arXiv preprint*, arXiv:1509.07794. Archivo: `he-2015-volume-preserving-charged-particles.pdf`.
10. Hernando, A., y Oliviero, A. (2020). Effects of Moderate Static Magnetic Field on Neural Systems Is a Non-invasive Mechanical Stimulation of the Brain Possible Theoretically? *Frontiers in Neuroscience*, 14, 419. DOI: `10.3389/fnins.2020.00419`. Archivo: `hernando-2020-smf-diamagnetic-anisotropy-membranes.pdf`.
11. Hernández Velázquez, J. D., Nussinov, Z., y Gama Goicochea, A. (2023). Self-Diffusion and Structure of a Quasi Two-Dimensional, Classical Coulomb Gas Under Increasing Magnetic Field and Temperature. *arXiv preprint*, arXiv:2312.09318. Archivo: `bohr-van-leeuwen-2d-coulomb-magnetic-md-2023.pdf`.
12. Hino, K., Frantzov, D. S., Kurashige, Y., y Antill, L. M. (2025). Introduction to modelling radical pair quantum spin dynamics with tensor networks. *arXiv preprint*, arXiv:2509.22104. Archivo: `molspin-radical-pair-spin-dynamics-2025.pdf`.
13. Meister, M. (2016). Physical limits to magnetogenetics. *eLife*, 5, e17210. arXiv:1604.01359. Archivo: `meister-2016-physical-limits-magnetogenetics.pdf`.
14. Nieto-Giraldo, D. F., Rodas Rodríguez, J. M., y Torres-Osorio, J. I. Incorporation of the magnetic field in GROMACS: validation and applications in biological systems. Universidad de Caldas. Archivo: `nieto.pdf`.
15. Nieves, P., Tranchida, J., Arapan, S., y Legut, D. (2021). Spin-lattice model for cubic crystals. *arXiv preprint*, arXiv:2012.05076. Archivo: `lammps-spin-lattice-md-2021.pdf`.
16. Peters, L. D. M., Tellgren, E. I., y Helgaker, T. (2023). Propagators for molecular dynamics in a magnetic field. *arXiv preprint*, arXiv:2306.08332. Archivo: `peters-2023-propagators-md-magnetic-field.pdf`.
17. Vuijk, H. D., Brader, J. M., y Sharma, A. (2019). Anomalous fluxes in overdamped Brownian dynamics with Lorentz force. *arXiv preprint*, arXiv:1812.01298. Archivo: `vuijk-2019-brownian-lorentz-anomalous-fluxes.pdf`.
18. Wang, B. (2018). Exponential energy-preserving methods for charged-particle dynamics in a strong and constant magnetic field. *arXiv preprint*, arXiv:1812.11038. Archivo: `wang-2018-exponential-energy-preserving-magnetic.pdf`.
19. Weeber, R., Nestler, F., Weik, F., Pippig, M., Potts, D., y Holm, C. (2018). Accelerating the calculation of dipolar interactions in particle based simulations with open boundary conditions by means of the P2NFFT method. *arXiv preprint*, arXiv:1808.10341. Archivo: `espresso-dipolar-magnetic-md-2018.pdf`.
20. Worcester, D. L. (1978). Structural origins of diamagnetic anisotropy in proteins. *Proceedings of the National Academy of Sciences of the United States of America*, 75(11), 5475–5477. Archivo: `worcester-1978-structural-origins-of-diamagnetic-anisotropy-in-proteins.pdf`.
21. Zablotskii, V., Polyakova, T., Lunov, O., y Dejneka, A. (2016). How a High-Gradient Magnetic Field Could Affect Cell Life. *Scientific Reports*, 6, 37407. DOI: `10.1038/srep37407`. Archivo: `zablotskii-2016-high-gradient-magnetic-field-cell-life.pdf`.

