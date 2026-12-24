"""
Genera los 6 diagramas didácticos vectoriales de alta resolución para el libro universitario
SMF-OPENMM usando Matplotlib y la paleta accesible para daltonismo Okabe-Ito.
Sin títulos globales (suptitle), etiquetas de panel en minúscula en negrita (a, b, c).
"""

from pathlib import Path
import numpy as np
import matplotlib as mpl
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch, Circle, Rectangle, Polygon, Arc

OUT_DIR = Path(__file__).resolve().parent / "figures_didactic"
OUT_DIR.mkdir(parents=True, exist_ok=True)

OI = {
    "blue": "#0072B2",
    "sky": "#56B4E9",
    "green": "#009E73",
    "orange": "#E69F00",
    "vermilion": "#D55E00",
    "purple": "#CC79A7",
    "yellow": "#F0E442",
    "black": "#000000",
    "gray": "#6E7781",
    "light": "#F2F6FA",
    "light_g": "#EEF7F4",
    "light_o": "#FDF3EE",
}

mpl.rcParams.update({
    "font.family": "sans-serif",
    "font.sans-serif": ["DejaVu Sans", "Arial", "Helvetica"],
    "mathtext.fontset": "dejavusans",
    "pdf.fonttype": 42,
    "ps.fonttype": 42,
    "axes.edgecolor": OI["black"],
    "axes.linewidth": 0.9,
    "axes.labelsize": 9.0,
    "xtick.labelsize": 8.0,
    "ytick.labelsize": 8.0,
    "legend.fontsize": 7.8,
})


def panel_label(ax, label, x=-0.10, y=1.06):
    ax.text(x, y, label, transform=ax.transAxes, fontsize=11.5, fontweight="bold",
            va="bottom", ha="left", color=OI["black"])


# -------------------------------------------------------------------------
# 1. diag_01_vectores_fuerza_torque.png
# -------------------------------------------------------------------------
def make_diag_01():
    fig, axes = plt.subplots(1, 3, figsize=(10.2, 3.3))
    plt.subplots_adjust(wspace=0.30, left=0.05, right=0.98, top=0.86, bottom=0.14)

    # Panel a: Producto cruz (regla de la mano derecha) para F_L = q(v x B)
    ax = axes[0]
    ax.set_xlim(-0.35, 1.45)
    ax.set_ylim(-0.30, 1.35)
    ax.set_aspect("equal")
    ax.axis("off")
    # Ejes sutiles proyectados en perspectiva 2D
    # v along +x, B oblique (into page / +y-x), F = q(v x B) upward (+y)
    origin = np.array([0.25, 0.25])
    # B vector (horizontal-right-up perspective representing z out/up)
    ax.annotate("", xy=(0.95, 0.62), xytext=origin,
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["blue"]))
    ax.text(0.98, 0.64, r"$\mathbf{B}$", fontsize=11, fontweight="bold", color=OI["blue"], va="center")
    # v vector (right-down perspective)
    ax.annotate("", xy=(1.12, 0.12), xytext=origin,
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["orange"]))
    ax.text(1.15, 0.11, r"$\mathbf{v}$", fontsize=11, fontweight="bold", color=OI["orange"], va="center")
    # Parallelogram plane shaded
    poly = Polygon([origin, [1.12, 0.12], [1.82 - 0.18 + 0.18, 0.49], [0.95, 0.62]],
                   closed=True, facecolor=OI["sky"], alpha=0.18, edgecolor=OI["gray"], lw=0.7, ls="--")
    ax.add_patch(poly)
    # Force vector perpendicular to plane (upward)
    ax.annotate("", xy=(0.25, 1.15), xytext=origin,
                arrowprops=dict(arrowstyle="-|>", lw=2.6, color=OI["vermilion"]))
    ax.text(0.28, 1.17, r"$\mathbf{F}_L = q(\mathbf{v}\times\mathbf{B})$", fontsize=9.2,
            fontweight="bold", color=OI["vermilion"], va="bottom", ha="left")
    # Right-angle square marker
    ax.plot([0.25, 0.36, 0.36], [0.36, 0.34, 0.23], color=OI["black"], lw=0.9)
    # Angle arc between v and B
    arc = Arc(origin, 0.48, 0.48, angle=0, theta1=-8.5, theta2=28.0, color=OI["black"], lw=1.0)
    ax.add_patch(arc)
    ax.text(0.55, 0.30, r"$\theta$", fontsize=9.5, color=OI["black"])
    # Charge dot
    ax.add_patch(Circle(origin, 0.055, facecolor=OI["orange"], edgecolor=OI["black"], lw=1.0, zorder=5))
    ax.text(origin[0], origin[1], "+", fontsize=8.5, fontweight="bold", ha="center", va="center", zorder=6)
    ax.text(0.55, -0.16, r"$|\mathbf{v}\times\mathbf{B}| = vB\sin\theta$", fontsize=8.5,
            ha="center", color=OI["black"],
            bbox=dict(boxstyle="round,pad=0.22", facecolor=OI["light"], edgecolor=OI["gray"], lw=0.6))
    panel_label(ax, "a", x=-0.02, y=1.03)

    # Panel b: Fuerza como derivada negativa del potencial F = -dU/dx
    ax = axes[1]
    x = np.linspace(-2.1, 2.1, 300)
    u = 0.5 * x**2
    ax.plot(x, u, color=OI["blue"], lw=2.2, label=r"$U(x) = \frac{1}{2}kx^2$")
    # Point at x = 1.25 -> slope > 0, force < 0
    xp, up = 1.25, 0.5 * 1.25**2
    xt = np.linspace(0.6, 1.9, 20)
    ax.plot(xt, up + 1.25 * (xt - xp), color=OI["gray"], lw=1.2, ls="--")
    ax.scatter([xp], [up], s=48, color=OI["vermilion"], edgecolor=OI["black"], zorder=5)
    ax.annotate("", xy=(xp - 0.85, up), xytext=(xp, up),
                arrowprops=dict(arrowstyle="-|>", lw=2.1, color=OI["vermilion"]))
    ax.text(xp - 0.56, up + 0.25, r"$F = -\frac{dU}{dx} < 0$", fontsize=7.8,
            color=OI["vermilion"], ha="center", fontweight="bold",
            bbox=dict(boxstyle="round,pad=0.14", facecolor="white", edgecolor="none", alpha=0.88))
    # Equilibrium minimum
    ax.scatter([0.0], [0.0], s=45, color=OI["green"], edgecolor=OI["black"], zorder=5)
    ax.text(0.0, 0.42, "Equilibrio\n" + r"($F = 0$)", fontsize=7.3, color=OI["green"],
            ha="center", va="bottom", fontweight="bold",
            bbox=dict(boxstyle="round,pad=0.14", facecolor="white", edgecolor="none", alpha=0.88))
    ax.annotate("", xy=(0.0, 0.08), xytext=(0.0, 0.39),
                arrowprops=dict(arrowstyle="-|>", lw=1.0, color=OI["green"]))
    # Left point x = -1.25 -> force > 0
    ax.scatter([-xp], [up], s=48, color=OI["vermilion"], edgecolor=OI["black"], zorder=5)
    ax.annotate("", xy=(-xp + 0.85, up), xytext=(-xp, up),
                arrowprops=dict(arrowstyle="-|>", lw=2.1, color=OI["vermilion"]))
    ax.set_xlabel("Posición $x$")
    ax.set_ylabel("Energía potencial $U(x)$")
    ax.set_xlim(-2.2, 2.2)
    ax.set_ylim(-0.25, 2.45)
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.legend(loc="upper center", frameon=False)
    panel_label(ax, "b", x=-0.16, y=1.03)

    # Panel c: Par de fuerzas (fuerza neta cero, torque distinto de cero)
    ax = axes[2]
    ax.set_xlim(-1.35, 1.35)
    ax.set_ylim(-1.10, 1.15)
    ax.set_aspect("equal")
    ax.axis("off")
    # Rigid rod tilted at 35 deg
    ang = np.deg2rad(35)
    p1 = np.array([-0.82 * np.cos(ang), -0.82 * np.sin(ang)])
    p2 = np.array([+0.82 * np.cos(ang), +0.82 * np.sin(ang)])
    ax.plot([p1[0], p2[0]], [p1[1], p2[1]], color=OI["black"], lw=5.0, solid_capstyle="round", zorder=2)
    ax.plot([p1[0], p2[0]], [p1[1], p2[1]], color="#DCE3EA", lw=2.8, solid_capstyle="round", zorder=3)
    ax.add_patch(Circle((0, 0), 0.08, facecolor=OI["black"], zorder=5))
    ax.text(0.0, -0.22, "CM", fontsize=7.8, ha="center", fontweight="bold")
    # Endpoints
    ax.add_patch(Circle(p1, 0.11, facecolor=OI["sky"], edgecolor=OI["black"], lw=1.0, zorder=4))
    ax.add_patch(Circle(p2, 0.11, facecolor=OI["sky"], edgecolor=OI["black"], lw=1.0, zorder=4))
    # Force arrows (couple: +F upward at p1, -F downward at p2 -> rotates clockwise toward +y? Let's make F point inward vertically to rotate toward B||y)
    ax.annotate("", xy=(p2[0], p2[1] + 0.56), xytext=(p2[0], p2[1] + 0.08),
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["vermilion"]))
    ax.text(p2[0] + 0.12, p2[1] + 0.42, r"$+\mathbf{F}$", fontsize=9.5, color=OI["vermilion"], fontweight="bold")
    ax.annotate("", xy=(p1[0], p1[1] - 0.56), xytext=(p1[0], p1[1] - 0.08),
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["vermilion"]))
    ax.text(p1[0] - 0.46, p1[1] - 0.44, r"$-\mathbf{F}$", fontsize=9.5, color=OI["vermilion"], fontweight="bold")
    # r vector
    ax.text(0.32, 0.09, r"$\mathbf{r}$", fontsize=9.0, color=OI["blue"], fontweight="bold")
    # Curved torque arrow
    arc_t = Arc((0, 0), 0.72, 0.72, angle=0, theta1=45, theta2=120, color=OI["green"], lw=2.0)
    ax.add_patch(arc_t)
    ax.annotate("", xy=(-0.18, 0.31), xytext=(-0.12, 0.34),
                arrowprops=dict(arrowstyle="-|>", lw=1.8, color=OI["green"]))
    ax.text(-0.08, 0.46, r"$\boldsymbol{\tau} = \mathbf{r}\times\mathbf{F}$", fontsize=8.8,
            color=OI["green"], fontweight="bold", ha="center")
    ax.text(0.0, -0.96, r"$\sum \mathbf{F}_i = \mathbf{0}$, pero $\boldsymbol{\tau} \neq \mathbf{0}$",
            fontsize=8.2, ha="center", color=OI["black"],
            bbox=dict(boxstyle="round,pad=0.22", facecolor=OI["light_g"], edgecolor=OI["green"], lw=0.7))
    panel_label(ax, "c", x=-0.02, y=1.03)

    fig.savefig(OUT_DIR / "diag_01_vectores_fuerza_torque.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


# -------------------------------------------------------------------------
# 2. diag_02_campo_fuerza_md.png
# -------------------------------------------------------------------------
def make_diag_02():
    fig, axes = plt.subplots(1, 2, figsize=(10.0, 3.8))
    plt.subplots_adjust(wspace=0.18, left=0.04, right=0.98, top=0.88, bottom=0.08)

    # Panel a: Anatomía del campo de fuerza clásico (AMBER14)
    ax = axes[0]
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 6.2)
    ax.axis("off")

    boxes = [
        (0.3, 4.35, 4.5, 1.45, OI["light"], OI["blue"], "Enlaces (estiramiento)", r"$k_b (r - r_0)^2$"),
        (5.2, 4.35, 4.5, 1.45, OI["light"], OI["blue"], "Ángulos (flexión)", r"$k_\theta (\theta - \theta_0)^2$"),
        (0.3, 2.35, 4.5, 1.45, OI["light"], OI["purple"], "Diedros (torsión)", r"$V_n [1 + \cos(n\phi - \gamma)]$"),
        (5.2, 2.35, 4.5, 1.45, OI["light_o"], OI["vermilion"], "Lennard-Jones (vdW)", r"$4\varepsilon [(\sigma/r)^{12} - (\sigma/r)^6]$"),
        (2.0, 0.35, 6.0, 1.45, OI["light_g"], OI["green"], "Electrostática (Coulomb + PME)", r"$q_i q_j / (4\pi\varepsilon_0 r_{ij})$"),
    ]
    for x0, y0, w, h, fc, ec, title, formula in boxes:
        rect = FancyBboxPatch((x0, y0), w, h, boxstyle="round,pad=0.08,rounding_size=0.18",
                              facecolor=fc, edgecolor=ec, lw=1.4)
        ax.add_patch(rect)
        ax.text(x0 + w / 2, y0 + h * 0.67, title, ha="center", va="center",
                fontsize=8.6, fontweight="bold", color=OI["black"])
        ax.text(x0 + w / 2, y0 + h * 0.28, formula, ha="center", va="center",
                fontsize=8.3, color=OI["black"])

    # Small header bar inside panel
    ax.text(5.0, 6.02, r"$U_{\mathrm{total}} = U_{\mathrm{enlaces}} + U_{\mathrm{ángulos}} + U_{\mathrm{diedros}} + U_{\mathrm{LJ}} + U_{\mathrm{Coulomb}}$",
            ha="center", va="center", fontsize=8.4, fontweight="bold", color=OI["black"])
    panel_label(ax, "a", x=0.01, y=1.02)

    # Panel b: Caja periódica (PBC) y ciclo de integración MD
    ax = axes[1]
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 6.2)
    ax.axis("off")

    # 3x3 PBC schematic (small on left)
    cx, cy, s = 2.0, 3.25, 1.25
    for ix in (-1, 0, 1):
        for iy in (-1, 0, 1):
            is_center = (ix == 0 and iy == 0)
            fc = OI["light"] if is_center else "#FFFFFF"
            ec = OI["blue"] if is_center else OI["gray"]
            lw = 1.8 if is_center else 0.7
            ls = "-" if is_center else "--"
            rect = Rectangle((cx + ix * s - s / 2, cy + iy * s - s / 2), s, s,
                             facecolor=fc, edgecolor=ec, lw=lw, ls=ls)
            ax.add_patch(rect)
            ax.add_patch(Circle((cx + ix * s - 0.12, cy + iy * s + 0.08), 0.14,
                                facecolor=OI["orange"] if is_center else OI["sky"],
                                edgecolor=OI["black"], lw=0.7, alpha=1.0 if is_center else 0.55))
            ax.add_patch(Circle((cx + ix * s + 0.25, cy + iy * s - 0.20), 0.09,
                                facecolor=OI["green"], edgecolor=OI["black"], lw=0.6,
                                alpha=1.0 if is_center else 0.45))
    ax.text(cx, 0.95, "Condiciones periódicas\n(PBC, copias imagen)", ha="center", va="top",
            fontsize=8.0, color=OI["black"], fontweight="bold")
    # Cycle diagram on right
    steps = [
        (7.2, 5.05, r"1. Posiciones $\mathbf{r}(t)$", OI["blue"]),
        (7.2, 3.60, r"2. Fuerzas $\mathbf{F} = -\nabla U$", OI["vermilion"]),
        (7.2, 2.15, r"3. Integrador (avanzo $\Delta t$)", OI["green"]),
        (7.2, 0.70, r"4. Nuevas $\mathbf{r}(t+\Delta t), \mathbf{v}$", OI["purple"]),
    ]
    for xs, ys, label, col in steps:
        r = FancyBboxPatch((xs - 2.15, ys - 0.42), 4.3, 0.84,
                           boxstyle="round,pad=0.06,rounding_size=0.16",
                           facecolor="#FFFFFF", edgecolor=col, lw=1.5)
        ax.add_patch(r)
        ax.text(xs, ys, label, ha="center", va="center", fontsize=8.0, fontweight="bold", color=OI["black"])
    for y_top, y_bot in [(4.58, 4.08), (3.13, 2.63), (1.68, 1.18)]:
        ax.annotate("", xy=(7.2, y_bot), xytext=(7.2, y_top),
                    arrowprops=dict(arrowstyle="-|>", lw=1.5, color=OI["black"]))
    # Loop-back arrow from step 4 to step 1
    ax.annotate("", xy=(9.42, 5.05), xytext=(9.42, 0.70),
                arrowprops=dict(arrowstyle="-|>", lw=1.5, color=OI["gray"],
                                connectionstyle="arc3,rad=0.28"))
    ax.text(9.72, 2.88, r"$t \leftarrow t+\Delta t$", rotation=90, va="center", ha="center",
            fontsize=7.6, color=OI["gray"], fontweight="bold")
    panel_label(ax, "b", x=0.01, y=1.02)

    fig.savefig(OUT_DIR / "diag_02_campo_fuerza_md.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


# -------------------------------------------------------------------------
# 3. diag_03_boris_baoab.png
# -------------------------------------------------------------------------
def make_diag_03():
    fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(10.2, 4.6), gridspec_kw={"height_ratios": [1.0, 1.25]})
    plt.subplots_adjust(hspace=0.22, left=0.03, right=0.98, top=0.90, bottom=0.06)

    # Panel a: Cadena simétrica B-A-R-O-R-A-B
    ax1.set_xlim(0, 14)
    ax1.set_ylim(0, 2.6)
    ax1.axis("off")

    blocks = [
        ("B", r"$\Delta t / 2$" + "\nImpulso\n" + r"$\mathbf{f}/m$", OI["blue"], OI["light"]),
        ("A", r"$\Delta t / 2$" + "\nDeriva\n" + r"$\mathbf{x}+=\mathbf{v}\frac{\Delta t}{2}$", OI["sky"], OI["light"]),
        ("R", r"$\Delta t / 2$" + "\nRotación\nBoris", OI["vermilion"], OI["light_o"]),
        ("O", r"$\Delta t$" + "\nTermostato\nLangevin", OI["green"], OI["light_g"]),
        ("R", r"$\Delta t / 2$" + "\nRotación\nBoris", OI["vermilion"], OI["light_o"]),
        ("A", r"$\Delta t / 2$" + "\nDeriva\n" + r"$\mathbf{x}+=\mathbf{v}\frac{\Delta t}{2}$", OI["sky"], OI["light"]),
        ("B", r"$\Delta t / 2$" + "\nImpulso\n" + r"$\mathbf{f}/m$", OI["blue"], OI["light"]),
    ]
    bw, bh = 1.55, 1.70
    gap = 0.37
    x_start = 0.35
    for idx, (letter, desc, ec, fc) in enumerate(blocks):
        x0 = x_start + idx * (bw + gap)
        rect = FancyBboxPatch((x0, 0.38), bw, bh, boxstyle="round,pad=0.04,rounding_size=0.14",
                              facecolor=fc, edgecolor=ec, lw=1.7)
        ax1.add_patch(rect)
        ax1.text(x0 + bw / 2, 1.75, letter, ha="center", va="center",
                 fontsize=13.5, fontweight="bold", color=ec)
        ax1.text(x0 + bw / 2, 0.96, desc, ha="center", va="center",
                 fontsize=7.3, color=OI["black"])
        if idx < len(blocks) - 1:
            ax1.annotate("", xy=(x0 + bw + gap - 0.04, 1.23), xytext=(x0 + bw + 0.04, 1.23),
                         arrowprops=dict(arrowstyle="-|>", lw=1.4, color=OI["black"]))
    panel_label(ax1, "a", x=0.0, y=0.96)

    # Panel b: Geometría de la rotación ortogonal de Boris en velocidad (izquierda) + punto medio tangente SETTLE (derecha)
    ax2.set_xlim(0, 14)
    ax2.set_ylim(0, 3.6)
    ax2.axis("off")

    # Left circle: |v^-| = |v^+|
    ccx, ccy, rad = 3.0, 1.75, 1.35
    ax2.add_patch(Circle((ccx, ccy), rad, facecolor="#FFFFFF", edgecolor=OI["gray"], lw=1.1, ls="--"))
    ang1, ang2 = np.deg2rad(125), np.deg2rad(55)
    vm = np.array([ccx + rad * np.cos(ang1), ccy + rad * np.sin(ang1)])
    vp = np.array([ccx + rad * np.cos(ang2), ccy + rad * np.sin(ang2)])
    # Auxiliary midpoint v' outside the circle along tangent
    vprime = np.array([ccx, ccy + rad / np.sin(ang2)])
    ax2.annotate("", xy=vm, xytext=(ccx, ccy), arrowprops=dict(arrowstyle="-|>", lw=2.1, color=OI["blue"]))
    ax2.annotate("", xy=vp, xytext=(ccx, ccy), arrowprops=dict(arrowstyle="-|>", lw=2.1, color=OI["vermilion"]))
    ax2.annotate("", xy=vprime, xytext=(ccx, ccy), arrowprops=dict(arrowstyle="-|>", lw=1.4, ls=":", color=OI["gray"]))
    ax2.plot([vm[0], vprime[0], vp[0]], [vm[1], vprime[1], vp[1]], color=OI["orange"], lw=1.6, ls="--")
    ax2.text(vm[0] - 0.12, vm[1] + 0.05, r"$\mathbf{v}^-$", fontsize=9.8, fontweight="bold", color=OI["blue"], ha="right")
    ax2.text(vp[0] + 0.12, vp[1] + 0.05, r"$\mathbf{v}^+$", fontsize=9.8, fontweight="bold", color=OI["vermilion"], ha="left")
    ax2.text(vprime[0], vprime[1] + 0.10, r"$\mathbf{v}' = \mathbf{v}^- + \mathbf{v}^- \times \mathbf{t}$",
             fontsize=8.0, color=OI["black"], ha="center")
    ax2.text(ccx, 0.15, r"Rotación exacta: $\|\mathbf{v}^+\| = \|\mathbf{v}^-\|$ (sin deriva energética)",
             fontsize=8.2, ha="center", fontweight="bold", color=OI["black"])

    # Right box: Tangent-space midpoint corrector for SETTLE/SHAKE
    rx, ry, rw, rh = 6.7, 0.40, 6.9, 2.80
    ax2.add_patch(FancyBboxPatch((rx, ry), rw, rh, boxstyle="round,pad=0.06,rounding_size=0.18",
                                 facecolor=OI["light"], edgecolor=OI["blue"], lw=1.3))
    ax2.text(rx + rw / 2, ry + rh - 0.42, "Corrector de punto medio implícito (SETTLE / SHAKE)",
             ha="center", va="center", fontsize=9.0, fontweight="bold", color=OI["blue"])
    ax2.text(rx + rw / 2, ry + rh - 1.00,
             r"Problema: proyectar $\mathcal{P}_T(\mathrm{Boris}(\mathbf{v}))$ drena energía $O((\Omega\Delta t)^2)$",
             ha="center", va="center", fontsize=8.0, color=OI["vermilion"])
    ax2.text(rx + rw / 2, ry + rh - 1.62,
             r"Solución (2 iteraciones): $\mathbf{v}^{(k+1)} = \mathcal{P}_T\!\left[\mathbf{v}^- + (\mathbf{v}^- + \mathbf{v}^{(k)})\times\mathbf{t}\right]$",
             ha="center", va="center", fontsize=8.3, color=OI["black"],
             bbox=dict(boxstyle="round,pad=0.22", facecolor="#FFFFFF", edgecolor=OI["green"], lw=1.0))
    ax2.text(rx + rw / 2, ry + 0.56,
             "Resultado verificado a $B = 500\\ \\mathrm{kT}$:\n"
             r"agua SPC/E conserva energía NVE ($< 5\times 10^{-6}$)",
             ha="center", va="center", fontsize=7.7, color=OI["green"], fontweight="bold")
    panel_label(ax2, "b", x=0.0, y=0.96)

    fig.savefig(OUT_DIR / "diag_03_boris_baoab.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


# -------------------------------------------------------------------------
# 4. diag_04_diamagnetismo_peptido_lipido.png
# -------------------------------------------------------------------------
def make_diag_04():
    fig, axes = plt.subplots(1, 3, figsize=(10.2, 3.45))
    plt.subplots_adjust(wspace=0.22, left=0.03, right=0.98, top=0.86, bottom=0.10)

    # Panel a: Plano peptídico C-O-N y vector normal n
    ax = axes[0]
    ax.set_xlim(-1.4, 1.5)
    ax.set_ylim(-1.1, 1.35)
    ax.set_aspect("equal")
    ax.axis("off")
    plane = Polygon([[-1.0, -0.45], [0.85, -0.55], [1.15, 0.20], [-0.70, 0.30]],
                    closed=True, facecolor=OI["sky"], alpha=0.25, edgecolor=OI["blue"], lw=1.4)
    ax.add_patch(plane)
    # Atoms C, O, N
    c_pt, o_pt, n_pt = np.array([-0.25, -0.10]), np.array([0.42, -0.32]), np.array([0.28, 0.14])
    ax.plot([c_pt[0], o_pt[0]], [c_pt[1], o_pt[1]], color=OI["black"], lw=2.0)
    ax.plot([c_pt[0], n_pt[0]], [c_pt[1], n_pt[1]], color=OI["black"], lw=2.0)
    for pt, col, lbl in [(c_pt, "#555555", "C$_i$"), (o_pt, OI["vermilion"], "O$_i$"), (n_pt, OI["blue"], "N$_{i+1}$")]:
        ax.add_patch(Circle(pt, 0.12, facecolor=col, edgecolor=OI["black"], lw=0.9, zorder=5))
        ax.text(pt[0], pt[1], lbl, fontsize=7.0, color="white", ha="center", va="center", fontweight="bold", zorder=6)
    # Normal vector n
    ax.annotate("", xy=(0.05, 1.05), xytext=(0.05, -0.08),
                arrowprops=dict(arrowstyle="-|>", lw=2.4, color=OI["vermilion"]))
    ax.text(0.16, 0.92, r"$\hat{\mathbf{n}} = \frac{\mathbf{u}\times\mathbf{w}}{\|\mathbf{u}\times\mathbf{w}\|}$",
            fontsize=8.8, color=OI["vermilion"], fontweight="bold")
    ax.text(0.05, -0.88, r"$\Delta\chi = K_\perp - K_\parallel = -5.36$" + "\n(plano paralelo a $\\mathbf{B}$)",
            fontsize=7.9, ha="center", color=OI["black"],
            bbox=dict(boxstyle="round,pad=0.20", facecolor=OI["light"], edgecolor=OI["blue"], lw=0.6))
    panel_label(ax, "a", x=0.0, y=1.04)

    # Panel b: Hélice alfa (Worcester 1978) alineada paralela a B
    ax = axes[1]
    ax.set_xlim(-1.4, 1.4)
    ax.set_ylim(-1.25, 1.35)
    ax.set_aspect("equal")
    ax.axis("off")
    t = np.linspace(-0.85, 0.85, 160)
    hx = 0.42 * np.sin(10.5 * t)
    ax.plot(hx, t, color=OI["blue"], lw=3.8, alpha=0.85, zorder=3)
    # Dashed B field along +z (vertical)
    ax.annotate("", xy=(0.98, 1.10), xytext=(0.98, -0.85),
                arrowprops=dict(arrowstyle="-|>", lw=2.2, color=OI["black"], ls="--"))
    ax.text(1.03, 1.00, r"$\mathbf{B}$", fontsize=10.5, fontweight="bold", color=OI["black"])
    # Helix axis arrow
    ax.annotate("", xy=(0.0, 1.12), xytext=(0.0, -0.98),
                arrowprops=dict(arrowstyle="-|>", lw=1.8, color=OI["green"]))
    ax.text(-0.12, 1.05, r"Eje $\alpha$", fontsize=8.0, color=OI["green"], ha="right", fontweight="bold")
    # Radial peptide normals
    for z_pos, side in [(-0.45, -1), (0.0, 1), (0.45, -1)]:
        ax.annotate("", xy=(side * 0.82, z_pos), xytext=(side * 0.40, z_pos),
                    arrowprops=dict(arrowstyle="-|>", lw=1.4, color=OI["vermilion"]))
    ax.text(0.0, -1.07, r"$\Delta\chi_{\mathrm{hélice}} = \frac{N}{2}|\Delta\chi_{\mathrm{pep}}|$" + "\n(hélice $\\parallel \\mathbf{B}$)",
            fontsize=7.9, ha="center", color=OI["black"],
            bbox=dict(boxstyle="round,pad=0.20", facecolor=OI["light_g"], edgecolor=OI["green"], lw=0.6))
    panel_label(ax, "b", x=0.0, y=1.04)

    # Panel c: Bicapa lipídica (Delta chi < 0) con cadenas perpendiculares a B (plano paralelo a B)
    ax = axes[2]
    ax.set_xlim(-1.45, 1.45)
    ax.set_ylim(-1.25, 1.35)
    ax.set_aspect("equal")
    ax.axis("off")
    # Bilayer oriented vertically (normal along x, acyl chains horizontal, plane parallel to vertical B!)
    for y_pos in np.linspace(-0.62, 0.72, 6):
        # Left leaflet
        ax.add_patch(Circle((-0.82, y_pos), 0.10, facecolor=OI["orange"], edgecolor=OI["black"], lw=0.8, zorder=4))
        ax.plot([-0.72, -0.10], [y_pos + 0.03, y_pos + 0.02], color=OI["black"], lw=1.6, zorder=2)
        ax.plot([-0.72, -0.10], [y_pos - 0.03, y_pos - 0.04], color=OI["black"], lw=1.6, zorder=2)
        # Right leaflet
        ax.add_patch(Circle((0.82, y_pos), 0.10, facecolor=OI["orange"], edgecolor=OI["black"], lw=0.8, zorder=4))
        ax.plot([0.72, 0.10], [y_pos + 0.03, y_pos + 0.02], color=OI["black"], lw=1.6, zorder=2)
        ax.plot([0.72, 0.10], [y_pos - 0.03, y_pos - 0.04], color=OI["black"], lw=1.6, zorder=2)
    ax.annotate("", xy=(1.22, 1.08), xytext=(1.22, -0.82),
                arrowprops=dict(arrowstyle="-|>", lw=2.2, color=OI["black"], ls="--"))
    ax.text(1.26, 0.98, r"$\mathbf{B}$", fontsize=10.5, fontweight="bold", color=OI["black"])
    ax.text(0.0, 1.04, r"Cadenas $\perp \mathbf{B}$", fontsize=8.0, ha="center", color=OI["vermilion"], fontweight="bold")
    ax.text(0.0, -1.07, r"$\Delta\chi_{\mathrm{CH}_2} = -1.63 < 0$" + "\n(plano membrana $\\parallel \\mathbf{B}$)",
            fontsize=7.9, ha="center", color=OI["black"],
            bbox=dict(boxstyle="round,pad=0.20", facecolor=OI["light_o"], edgecolor=OI["orange"], lw=0.6))
    panel_label(ax, "c", x=0.0, y=1.04)

    fig.savefig(OUT_DIR / "diag_04_diamagnetismo_peptido_lipido.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


# -------------------------------------------------------------------------
# 5. diag_05_gradiente_kelvin.png
# -------------------------------------------------------------------------
def make_diag_05():
    fig, axes = plt.subplots(1, 2, figsize=(9.8, 3.6))
    plt.subplots_adjust(wspace=0.28, left=0.05, right=0.97, top=0.87, bottom=0.14)

    # Panel a: Líneas de campo divergentes (grad B > 0 hacia arriba, div B = 0) y fuerzas de Kelvin
    ax = axes[0]
    ax.set_xlim(-2.2, 2.2)
    ax.set_ylim(-0.2, 3.2)
    ax.axis("off")
    # Converging field lines upward (stronger B at top)
    for x_base in np.linspace(-1.6, 1.6, 7):
        z = np.linspace(0.1, 2.9, 50)
        x_line = x_base * (1.0 - 0.19 * z)
        ax.plot(x_line, z, color=OI["blue"], lw=1.3, alpha=0.75)
        ax.annotate("", xy=(x_base * (1.0 - 0.19 * 2.3), 2.3),
                    xytext=(x_base * (1.0 - 0.19 * 1.9), 1.9),
                    arrowprops=dict(arrowstyle="-|>", lw=1.1, color=OI["blue"]))
    ax.text(0.0, 3.12, r"Campo intenso ($|\mathbf{B}|^2$ alto, $\nabla\cdot\mathbf{B}=0$)",
            ha="center", fontsize=8.3, fontweight="bold", color=OI["blue"])
    ax.text(0.0, -0.02, r"Campo débil ($|\mathbf{B}|^2$ bajo)", ha="center", fontsize=8.1, color=OI["gray"])

    # Paramagnetic particle attracted upward
    p_para = (-1.05, 1.05)
    ax.add_patch(Circle(p_para, 0.24, facecolor=OI["vermilion"], edgecolor=OI["black"], lw=1.0, zorder=5))
    ax.text(p_para[0], p_para[1], r"$\chi>0$", fontsize=7.0, color="white", ha="center", va="center", fontweight="bold", zorder=6)
    ax.annotate("", xy=(p_para[0], p_para[1] + 0.85), xytext=(p_para[0], p_para[1] + 0.26),
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["vermilion"]))
    ax.text(p_para[0] - 0.12, p_para[1] + 0.94, "Paramagnético\n(atraído)", fontsize=7.4,
            ha="center", va="bottom", color=OI["vermilion"], fontweight="bold",
            bbox=dict(boxstyle="round,pad=0.14", facecolor="white", edgecolor="none", alpha=0.85))

    # Diamagnetic particle repelled downward
    p_dia = (0.95, 1.75)
    ax.add_patch(Circle(p_dia, 0.24, facecolor=OI["green"], edgecolor=OI["black"], lw=1.0, zorder=5))
    ax.text(p_dia[0], p_dia[1], r"$\chi<0$", fontsize=7.0, color="white", ha="center", va="center", fontweight="bold", zorder=6)
    ax.annotate("", xy=(p_dia[0], p_dia[1] - 0.90), xytext=(p_dia[0], p_dia[1] - 0.26),
                arrowprops=dict(arrowstyle="-|>", lw=2.3, color=OI["green"]))
    ax.text(p_dia[0] + 0.08, p_dia[1] - 0.98, "Diamagnético\n(repelido)", fontsize=7.4,
            ha="center", va="top", color=OI["green"], fontweight="bold")
    panel_label(ax, "a", x=0.0, y=1.03)

    # Panel b: Perfil lineal (salto en borde PBC) vs perfil periódico suave
    ax = axes[1]
    z_norm = np.linspace(0.0, 2.0, 400)
    b_lin = (z_norm % 1.0)
    b_per = 0.5 + 0.45 * np.sin(2.0 * np.pi * z_norm)
    ax.plot(z_norm, b_lin, color=OI["vermilion"], lw=1.9, ls="--", label="Lineal en PBC (salto discontinuo)")
    ax.plot(z_norm, b_per, color=OI["blue"], lw=2.2, label=r"Periódico: $B_0 + \Delta B\sin(2\pi z / L_z)$")
    ax.axvline(1.0, color=OI["black"], lw=1.0, ls=":")
    ax.text(1.02, 0.10, "Frontera\nperiódica", fontsize=7.5, color=OI["black"])
    ax.set_xlabel(r"Coordenada normalizada $z / L_z$")
    ax.set_ylabel(r"Perfil relativo $B_z(z)$")
    ax.set_ylim(-0.08, 1.18)
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.legend(loc="upper left", frameon=False)
    panel_label(ax, "b", x=-0.12, y=1.03)

    fig.savefig(OUT_DIR / "diag_05_gradiente_kelvin.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


# -------------------------------------------------------------------------
# 6. diag_06_arquitectura_smf_openmm.png
# -------------------------------------------------------------------------
def make_diag_06():
    fig, ax = plt.subplots(figsize=(10.2, 3.8))
    ax.set_xlim(0, 14)
    ax.set_ylim(0, 5.2)
    ax.axis("off")

    def draw_box(x, y, w, h, title, body, ec, fc):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.05,rounding_size=0.18",
                                    facecolor=fc, edgecolor=ec, lw=1.55))
        ax.text(x + w / 2, y + h - 0.36, title, ha="center", va="center",
                fontsize=8.3, fontweight="bold", color=ec)
        ax.text(x + w / 2, y + (h - 0.50) / 2 + 0.05, body, ha="center", va="center",
                fontsize=7.3, color=OI["black"])

    # Capa 1 (Pre-MD)
    draw_box(0.35, 2.95, 3.1, 1.75, "1. Catálogo JSON",
             "babaei_table_s1.json\nTabla S1 Babaei (2017)\nPept., arom., pol., CH₂", OI["orange"], OI["light_o"])
    draw_box(0.35, 0.55, 3.1, 1.75, "2. Topología OpenMM",
             "Proteína (PDB / AMBER14)\nBicapa lipídica (POPC...)\nAgua + Na⁺ / Cl⁻", OI["sky"], OI["light"])
    draw_box(4.45, 1.70, 3.0, 1.85, "3. Mapeador Pre-MD",
             "mapping.py\nRecorrido único\nMapa auditable JSON\nMúltiples K por residuo", OI["green"], OI["light_g"])

    # Arrows into mapper
    ax.annotate("", xy=(4.40, 2.90), xytext=(3.50, 3.82), arrowprops=dict(arrowstyle="-|>", lw=1.6, color=OI["black"]))
    ax.annotate("", xy=(4.40, 2.35), xytext=(3.50, 1.42), arrowprops=dict(arrowstyle="-|>", lw=1.6, color=OI["black"]))

    # Capa 2 (Módulos físicos OpenMM 8)
    draw_box(8.35, 3.45, 2.75, 1.30, "diamagnetism.py",
             "Bx_dia, By_dia, Bz_dia\nPlanar (3) / Axial (2)\nCentroides cooperativos", OI["blue"], OI["light"])
    draw_box(8.35, 1.90, 2.75, 1.25, "lorentz.py",
             "Bx_lor, By_lor, Bz_lor\nBoris-BAOAB + SETTLE\nsin CMMotionRemover", OI["vermilion"], OI["light_o"])
    draw_box(8.35, 0.35, 2.75, 1.25, "external_fields.py",
             "Gradiente de Kelvin\nCampo eléctrico / Faraday\nGrupos independientes", OI["purple"], "#F8F1F6")

    ax.annotate("", xy=(8.30, 4.10), xytext=(7.50, 2.85), arrowprops=dict(arrowstyle="-|>", lw=1.5, color=OI["blue"]))
    ax.annotate("", xy=(8.30, 2.52), xytext=(7.50, 2.60), arrowprops=dict(arrowstyle="-|>", lw=1.5, ls="--", color=OI["vermilion"]))
    ax.annotate("", xy=(8.30, 0.98), xytext=(7.50, 2.35), arrowprops=dict(arrowstyle="-|>", lw=1.5, ls="--", color=OI["purple"]))

    # Context GPU OpenMM 8
    draw_box(11.80, 1.30, 1.95, 2.65, "OpenMM 8",
             "Context único\nCUDA / OpenCL\no CPU\n\nSin recompilar\ncódigo C++", OI["black"], "#EAECEF")
    for yy in (4.10, 2.52, 0.98):
        ax.annotate("", xy=(11.75, 2.62), xytext=(11.15, yy),
                    arrowprops=dict(arrowstyle="-|>", lw=1.5, color=OI["black"]))

    # Layer labels
    ax.text(3.9, 4.92, "CAPA 1: ASIGNACIÓN PRE-MD (CPU, una sola vez)", fontsize=7.6,
            fontweight="bold", ha="center", color=OI["green"])
    ax.text(10.9, 4.92, "CAPA 2: INTEGRACIÓN Y FUERZAS (GPU)", fontsize=7.6,
            fontweight="bold", ha="center", color=OI["black"])

    fig.savefig(OUT_DIR / "diag_06_arquitectura_smf_openmm.png", dpi=320, bbox_inches="tight")
    plt.close(fig)


if __name__ == "__main__":
    make_diag_01()
    make_diag_02()
    make_diag_03()
    make_diag_04()
    make_diag_05()
    make_diag_06()
    print("Generated all 6 didactic diagrams in:", OUT_DIR)
