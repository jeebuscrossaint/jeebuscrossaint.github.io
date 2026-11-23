#set page(margin: (x: 0.8in, y: 0.6in))
#set text(font: "Libertinus Serif", size: 10pt)
#set par(justify: false)
#let lc = rgb("#173a5e")

#align(center)[
  #text(size: 15pt, weight: "bold")[AMARNATH S. PATEL]
  #v(0.15em)
  #text(size: 10.5pt)[
    Orlando, FL |
    #link("mailto:amarnath.patel@ucf.edu")[#text(fill: lc)[#underline[amarnath.patel\@ucf.edu]]] |
    #link("https://apatel.co")[#text(fill: lc)[#underline[apatel.co]]] |
    #link("https://github.com/jeebuscrossaint")[#text(fill: lc)[#underline[github.com/jeebuscrossaint]]] |
    #link("https://orcid.org/0009-0008-9460-082X")[#text(fill: lc)[#underline[ORCID 0009-0008-9460-082X]]]
  ]
]
#v(0.2em)
#line(length: 100%, stroke: 0.5pt)

#v(0.1em)
*Research interests:* computational statistical physics and inference — forward models of physical systems, simulation-based inverse problems, uncertainty quantification, and the statistical physics of learning.

/* ── EDUCATION ── */
#v(0.1em)
#text(size: 11pt, weight: "bold")[EDUCATION]
#v(0.1em)

#grid(
  columns: (1fr, auto, auto),
  column-gutter: 1em,
  [*University of Central Florida*], [*Undergraduate Student*], [*4.00 GPA*]
)
#grid(
  columns: (1fr, auto),
  [B.S. in Physics (Optics & Lasers) and Mathematics, Computer Science Minor (43 credit hours)], [August 2025 – Present]
)

#v(0.1em)
#grid(
  columns: (1fr, auto),
  [*Florida Atlantic University*], [*3.66 GPA*]
)
#grid(
  columns: (1fr, auto),
  [University coursework completed via FAU High School, ages 14–18 (108 credit hours; 3 more at Palm Beach State College)], [August 2021 – May 2025]
)

/* ── RESEARCH EXPERIENCE ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[RESEARCH EXPERIENCE]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  [*UCF Physics Department — Computational Soft Matter, Undergraduate Researcher*], [Fall 2026 – Present]
)
#grid(columns: (1fr,), [_Supervisor: Dr. Aniket Bhattacharya_])
- Applying distorted-wave ("dressed") Born theory to light scattering from core–corona particles (dense core, soft polymer brush), toward a first-author paper: the regime where plain Born ignores the core's field, layered Mie needs a round shell, and DDA is too slow to run over many MD frames. The core is treated exactly and each brush element to first order, driven by the core's near field and radiating back through it by reciprocity; the theory reduces to the Debye equation at zero core contrast.
- Validated against exact coated-sphere Mie (cores 50–400 nm, index 1.1–1.5): dressed error $<$#h(0.1em)1% vs. up to 60% for plain Born, halving with shell contrast as a first-order theory should while Born's does not; and against an exact 848-bead coupled-dipole Janus corona, orientation-averaged (0.1–0.3% vs. 7–20%). Showed that at first order the averaged signal sees only the radial corona profile (Janus/full = 0.49–0.50) and depolarized light arises only through the core's field. Presented at group meeting (November 2026).
- Extended point-coordinate Debye-equation scattering code and theory notes for computing $I(q)$ from molecular-dynamics trajectories (form factors, Guinier/Porod/Kratky, polydispersity, Percus–Yevick structure factors), and mapped where Rayleigh, Born, anomalous-diffraction and geometric-optics approximations fail vs. exact Mie.

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*#link("https://creol.ucf.edu/astrophotonics/")[#text(fill: lc)[#underline[UCF Astrophotonics Lab]]], CREOL — Undergraduate Researcher*], [August 2025 – Present]
)
#grid(columns: (1fr,), [_Supervisor: Dr. Stephen Eikenberry_])
- Recovering the wavelength-dependent complex transfer matrix of a photonic lantern (interferograms to LP-mode amplitudes and phases) by #link("https://github.com/jeebuscrossaint/digital-holography-automation")[#text(fill: lc)[#underline[off-axis digital holography]]], extending Dobias et al., _Opt. Express_ *34*(9), 17217 (2026); each input port across 1525–1575 nm yields one row of the matrix.
- Wrote the reconstruction: FFT sideband demodulation, joint fit of mode-field diameter, defocus and field position, and LP-mode decomposition. Fidelity $|⟨E_"rec", E_"sim"⟩|^2$ of 97.2 ± 0.5% on a 51-frame single-port sweep and 92.7 ± 1.7% on a 7-port sweep acquired by Rumana Akhter with this software. Reproduced the lab's 969-frame, 19-port analysis (96.68% vs. 96.89% originally; carrier centroids identical to 0.000 px) in 65 s on 8 processes, and showed that one shared basis centre costs this lantern 12.5 fidelity points.
- Automated the four-instrument chain (tunable laser, InGaAs camera, fiber switch, motorized polarization paddles) with in-loop polarization optimization and saturation flagging, so a full all-port × wavelength sweep runs unattended instead of taking hours of hand-tuning per session.
- Own the telescope-node software for #link("https://creol.ucf.edu/astrophotonics/creol-astrophotonics-polyoculus/")[#text(fill: lc)[#underline[PolyOculus]]], an array of 8 telescopes on Jetson Nanos: custom mainline Linux 7.1 kernel replacing NVIDIA's end-of-life Ubuntu 18.04, an Ansible fleet that rebuilds any node in #sym.tilde#h(0.1em)20 min, centroid autoguiding (simulated error 3.01″ → 0.29″ RMS), and closed-loop piezo fast-steering-mirror control.

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*UCF Physics Department — Undergraduate Research Assistant*], [March 2026 – Present]
)
#grid(columns: (1fr,), [_Physics Education Research — Dr. Zhongzhou Chen (NSF Award 2421299; Gates Foundation INV-076932)_])
- Built the #link("https://github.com/jeebuscrossaint/estela")[#text(fill: lc)[#underline[ESTELA]]] Exam Builder (Rust/Tauri desktop app for Windows, macOS and Linux): up to 10 isomorphic exam versions with keys from a 1,200-problem bank. Co-built an LLM problem generator; its language-model reviewer missed all 3 of 12 pilot keys that contradicted their own questions, so replaced it with a deterministic check that derives each key from the problem (9/12 → 12/12 correct).
- Built a hybrid LLM-plus-code bank auditor: on 480 planted defects in 16 classes it matched a lone LLM judge's catch rate (92% vs. 93%) with a third of the false alarms (22% vs. 65%). Materials authored for the project are in use by external adopters following a faculty workshop. Manuscript in preparation.

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*#link("https://github.com/inconspicuous-buisness-venture/chameleon-testing")[#text(fill: lc)[#underline[FAU Grant-Funded AI Safety Research Project]]] (High School)*], [January 2024 – April 2025]
)
#grid(columns: (1fr,), [_Supervisor: Tucker Hindle, Florida Atlantic University_])
- Benchmarked 10 coherence and detection methods (GPT-2 perplexity, RoBERTa, BERT NSP, LSA, NLI, burstiness): GPT-2 perplexity separated coherent from incoherent text 3.35× (17.5 vs. 58.5), while BERT NSP carried no signal.
- Co-developed four evasion pipelines (iterative rewriting, tree search, 3,125-sequence list branching, reinforcement learning) and found a consistent quality–evasion tradeoff. Funded by an FAU Office of Undergraduate Research and Inquiry grant; presented at the Wilkes Honors College Symposium (2025).

/* ── OTHER EXPERIENCE ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[OTHER EXPERIENCE]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  [*Secretary — National Society of Black Physicists (NSBP), UCF Chapter*], [2025 – Present]
)
- Coordinate meetings, records, and communications for the UCF student chapter of the National Society of Black Physicists.

#v(0.15em)
#block(breakable: false)[
#grid(
  columns: (1fr, auto),
  [*President — Coding Club, Florida Atlantic University (High School)*], [2023 – 2025]
)
- Founded and led a student coding club; organized meetings and collaborative programming projects with peers.
]

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*Teaching Assistant — Calculus (High School)*], [August 2024 – May 2025]
)
- Assisted 70 undergraduate students with learning calculus; office hours, exam review, grading. Part-time (10 h/week).

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*#link("https://github.com/YamanDevelopment/AEV-Software")[#text(fill: lc)[#underline[Advanced Experimental Vehicles]]] — Programmer, Leader, Builder (High School)*], [November 2023 – May 2025]
)
- Created the team's telemetry repository and co-built the Raspberry Pi 5 stack (Arch Linux ARM, Hyprland, WireGuard VPN) streaming battery-management, GPS and camera data live to anywhere in the world.
- 2nd Place, Cruiser Division, 2024 Solar Car Challenge; Lockheed Martin Award for "Highest Level of Engineering Excellence."

/* ── PRESENTATIONS ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[PRESENTATIONS]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  column-gutter: 1em,
  [*Batch Processing for Automated Grading via Azure OpenAI*], [June 2026]
)
University of Central Florida, Downtown Campus. ESTELA project (Physics Education Research, Dr. Zhongzhou Chen).

#v(0.15em)
#grid(
  columns: (1fr, auto),
  [*Assessing the Efficacy of AI Detectors and Countermeasures in Generative AI*], [April 2025]
)
Wilkes Honors College Undergraduate Research Symposium, Florida Atlantic University.

/* ── TECHNICAL REPORTS ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[TECHNICAL REPORTS]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  [*#link("https://apatel.co/ai-safety.pdf")[#text(fill: lc)[#underline[Assessing the Efficacy of AI Detectors and Countermeasures in Generative AI]]]*], [2025]
)
- J. M. Pindell, *A. Patel*, et al. (6 authors), Wilkes Honors College Symposium. Across 1,210 texts from Gemini and GPT-4o scored by 3 detectors, iterative paraphrasing defeated RoBERTa within one pass but not GPTZero (R#super[2] #sym.lt.eq 0.008); a RoBERTa coherence filter reached F1 0.75.

/* ── PROJECTS ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[SELECTED PROJECTS]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  [*#link("https://stardust.apatel.co")[#text(fill: lc)[#underline[Stardust]]] — Bayesian Orbit Inference and Archival Recovery of Near-Earth Asteroids*], [October 2026 – Present]
)
- From only an asteroid's first 4 days of sightings, a batched GPU N-body integrator in PyTorch (DE440 perturbers, solar relativity; 10#super[5] orbits × 1 yr in 23 s) projects the orbit posterior onto years of pre-discovery ZTF images, searched by a 1.9M-parameter U-Net and a streak matched filter; images where it should have appeared but did not reweight the posterior (the archive as a likelihood). Matches JPL's 2024 YR4 2032 miss distance to 0.4%.
- Backtest on 72 asteroids once on NASA's Sentry impact-risk list: 167 verified, never-connected sightings of 22, tightening their orbits up to 52× (median 7.1×); frozen held-out rounds recovered 16 of 50. 202 unreported sightings of 23 asteroids still on Sentry; 2025 FP10 recovered 6.3 years before its discovery. At the camera's limit the U-Net finds 57.5% of asteroids, where the matched filter finds none.
- Pre-registered blind study in prep. for _AJ_: injection-tested completeness, decoy-calibrated false-discovery control, and the first census of ZTF asteroid detections never reported to the MPC; MPC submissions under ZTF review.

#grid(
  columns: (1fr, auto),
  [*#link("https://github.com/jeebuscrossaint/CELERIS")[#text(fill: lc)[#underline[CELERIS]]] — Independent RCWA Engine for Metalens Design (sole author, AI-assisted)*], [June 2026 – Present]
)
- Directed AI-assisted development of a from-scratch rigorous coupled-wave analysis (RCWA) solver and metalens pipeline (C++23/CUDA, Python bindings, GUI, GDSII mask export). Matches Stanford S#super[4] to 7#sym.times#h(0.05em)10#super[-8] (TE) and grcwa to all quoted digits; reproduces published metalenses (Khorasaninejad et al., _Science_ 2016; Chen et al., _Nat. Nanotechnol._ 2018). Adds gradient-based inverse design, fabrication-tolerance Monte Carlo, and a CUDA far-field kernel 120–190× faster than the multithreaded CPU path.
- Measured 36 single-etch TiO#sub[2], GaN and Si#sub[3]N#sub[4] meta-atom libraries against the Presutti–Monticone delay–bandwidth bound, with band-sampling and Fourier-order convergence checks: none exceeds it, and libraries #sym.gt.eq 0.8 µm tall reach 29–55% of it. Full lens designs (Strehl #sym.gt.eq 0.8) showed the standard group-delay-span estimate overstates propagation-phase achromat aperture by up to #sym.tilde#h(0.1em)3× (12–20 µm reached vs. 24–41 µm predicted), while geometric-phase achromats reach 26.4–32 µm. A substrate-swap control traced the material gap to substrate and period.
- v1.0.0 archived on Zenodo (#link("https://doi.org/10.5281/zenodo.21891345")[#text(fill: lc)[#underline[doi:10.5281/zenodo.21891345]]]); sole-author _Journal of Open Source Software_ paper to be submitted December 2026.

/* ── SKILLS ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[TECHNICAL SKILLS]
#v(0.1em)

*Computational Physics:* Monte Carlo uncertainty propagation, N-body integration, inverse problems & phase retrieval, scattering theory (Mie, Born/distorted-wave Born, coupled-dipole, Debye equation), electromagnetic simulation (RCWA), GPU/CUDA acceleration

*Machine Learning & Data:* PyTorch, convolutional networks (U-Net), NumPy, SciPy, FFT & signal processing

*Instrumentation:* interferometric alignment, tunable IR laser and motorized polarization control, GPIB/VISA, INDI, GigE Vision cameras, FITS & GDSII formats

*Programming Languages:* C/C++, CUDA, Python, Shell (Fish, Bash, tcsh), LaTeX/Typst

*Tools:* Linux (incl. embedded kernel bring-up on NVIDIA Jetson), Git, CMake, Ansible, Qt/PySide6

/* ── COURSEWORK ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[SELECTED COURSEWORK]
#v(0.1em)

*Physics:* Electricity & Magnetism I (in progress), Mathematical Methods for Physics, Modern Physics, Quantum Information Processing, Geometric Optics & Lab

*Mathematics:* Linear Algebra (proof-based, in progress), Partial Differential Equations (in progress), Complex Variables, Matrix & Linear Algebra, Statistical Methods

*Computer Science:* Deep Learning, Data Structures & Algorithm Analysis, Computer Architecture, Discrete Structures

/* ── HONORS ── */
#v(0.2em)
#line(length: 100%, stroke: 0.3pt)
#v(0.1em)
#text(size: 11pt, weight: "bold")[HONORS & AWARDS]
#v(0.1em)

#grid(
  columns: (1fr, auto),
  [UCF institutional nominee — Barry Goldwater Scholarship and Astronaut Scholarship], [2026 – 2027]
)
#grid(
  columns: (1fr, auto),
  [President's Honor Roll, University of Central Florida (Fall 2025, Spring 2026)], [2025 – 2026]
)
#grid(
  columns: (1fr, auto),
  [Florida Bright Futures — Florida Academic Scholars (highest tier; 100% tuition)], [2025]
)
#grid(
  columns: (1fr, auto),
  [Lockheed Martin Award — "Highest Level of Engineering Excellence," Solar Car Challenge], [2024]
)
#grid(
  columns: (1fr, auto),
  [2nd Place, Cruiser Division, Solar Car Challenge (FAU Advanced Experimental Vehicles)], [2024]
)
#grid(
  columns: (1fr, auto),
  [1st Place, Night Hacks Hackathon — UniUtils (course schedule generator & classroom finder)], [2023]
)
