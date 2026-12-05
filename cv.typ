#set page(margin: (x: 0.7in, y: 0.55in))
#set text(font: "Libertinus Serif", size: 10pt)
#set par(justify: false, leading: 0.58em, spacing: 0.85em)
#let lc = rgb("#173a5e")
#let ln(url, body) = link(url)[#text(fill: lc)[#underline[#body]]]

#let section(title) = {
  v(0.2em)
  line(length: 100%, stroke: 0.3pt)
  v(0.1em)
  text(size: 11pt, weight: "bold")[#title]
  v(0.1em)
}
#let entry(left, right) = grid(columns: (1fr, auto), column-gutter: 1em, left, right)

#align(center)[
  #text(size: 15pt, weight: "bold")[AMARNATH S. PATEL]
  #v(0.15em)
  #text(size: 10.5pt)[
    Orlando, FL |
    #ln("mailto:amarnath.patel@ucf.edu")[amarnath.patel\@ucf.edu] |
    #ln("https://apatel.co")[apatel.co] |
    #ln("https://github.com/jeebuscrossaint")[github.com/jeebuscrossaint] |
    #ln("https://orcid.org/0009-0008-9460-082X")[ORCID 0009-0008-9460-082X]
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
#entry([B.S. in Physics (Optics & Lasers) and Mathematics, Computer Science Minor (43 credit hours)], [August 2025 – Present])

#v(0.1em)
#entry([*Florida Atlantic University*], [*3.66 GPA*])
#entry([University coursework completed via FAU High School, ages 14–18 (108 credit hours)], [August 2021 – May 2025])

/* ── HONORS ── */
#section[HONORS & AWARDS]

#entry([UCF institutional nominee — Barry Goldwater Scholarship and Astronaut Scholarship], [2026 – 2027])
#entry([Florida Bright Futures — Florida Academic Scholars (highest tier; 100% tuition)], [2025])
#entry([1st Place, Night Hacks Hackathon — UniUtils (course schedule generator & classroom finder)], [2023])

/* ── PUBLICATIONS & PRESENTATIONS ── */
#section[PUBLICATIONS & PRESENTATIONS]

- S. S. Eikenberry et al. (incl. *A. Patel*), "#ln("https://spie.org/photonics-west/presentation/Sub-diffraction-imaging-and-precision-wavefront-sensing-with-photonic-lanterns/14472-7")[Sub-diffraction imaging and precision wavefront sensing with photonic lanterns]," Photonic Instrumentation Engineering XIV, SPIE Photonics West, San Francisco, paper 14472-7, 1 February 2027 (accepted).
- *A. Patel*, #ln("https://github.com/jeebuscrossaint/CELERIS")[CELERIS]: rigorous coupled-wave analysis engine for metalens design, v1.0.0. Software, Zenodo (2026), #ln("https://doi.org/10.5281/zenodo.21891345")[doi:10.5281/zenodo.21891345].
- *A. Patel*, "Group-delay limits of single-etch metasurface libraries" (working title). Sole-author manuscript in preparation for _Applied Optics_; submission planned January 2027.
- J. M. Pindell, *A. Patel*, et al. (6 authors), "#ln("https://apatel.co/ai-safety.pdf")[Assessing the Efficacy of AI Detectors and Countermeasures in Generative AI]." Technical report, Wilkes Honors College, Florida Atlantic University (2025). Presented at the Wilkes Honors College Undergraduate Research Symposium, April 2025.

/* ── RESEARCH EXPERIENCE ── */
#section[RESEARCH EXPERIENCE]

#entry([*#ln("https://stardust.apatel.co")[Stardust] — Bayesian Orbit Inference and Archival Recovery of Near-Earth Asteroids (independent)*], [October 2026 – Present])
- Built a batched GPU N-body integrator in PyTorch (DE440 perturbers, solar relativity; 10#super[5] orbits × 1 yr in 23 s) that projects an asteroid's orbit posterior from its first 4 days of sightings onto years of pre-discovery ZTF images, searched by a 1.9M-parameter U-Net and a streak matched filter; non-detections reweight the posterior. Matches JPL's 2024 YR4 2032 miss distance to 0.4%.
- Backtest on 72 asteroids once on NASA's Sentry impact-risk list: 167 verified, never-connected sightings of 22, tightening their orbits up to 52× (median 7.1×). Found 202 unreported sightings of 23 asteroids still on Sentry; recovered 2025 FP10 6.3 years before its discovery. At the camera's limit the U-Net finds 57.5% of asteroids, where the matched filter finds none.
- Planning a pre-registered blind study for _AJ_ (injection-tested completeness, decoy-calibrated false-discovery control) and the first census of ZTF asteroid detections never reported to the MPC; MPC submissions under ZTF review.

#v(0.15em)
#entry([*#ln("https://creol.ucf.edu/astrophotonics/")[UCF Astrophotonics Lab], CREOL — Undergraduate Researcher*], [September 2025 – Present])
#grid(columns: (1fr,), [_Supervisor: Dr. Stephen Eikenberry_])
- Recovering a photonic lantern's wavelength-dependent complex transfer matrix (1525–1575 nm, one row per input port) by #ln("https://github.com/jeebuscrossaint/digital-holography-automation")[off-axis digital holography], extending Dobias et al., _Opt. Express_ *34*(9), 17217 (2026).
- Consolidated the lab's reconstruction into a tested library (FFT sideband demodulation, joint mode-field/defocus/position fit, LP-mode decomposition): fidelity 97.2 ± 0.5% single-port and 92.7 ± 1.7% across 7 ports. Reproduced the lab's 969-frame, 19-port analysis while cutting its runtime from #sym.tilde#h(0.1em)8 h to 65 s on 8 processes, and showed one shared basis center costs this lantern 12.5 fidelity points.
- Automated the four-instrument chain (tunable laser, InGaAs camera, fiber switch, motorized polarization paddles) with in-loop polarization optimization, so all-port × wavelength sweeps run unattended.
- Own the telescope-node software for #ln("https://creol.ucf.edu/astrophotonics/creol-astrophotonics-polyoculus/")[PolyOculus] (8 telescopes on Jetson Nanos): mainline Linux 7.1 kernel replacing NVIDIA's end-of-life Ubuntu 18.04, an Ansible fleet that rebuilds any node in #sym.tilde#h(0.1em)20 min, centroid autoguiding (simulated 3.01″ → 0.29″ RMS), and closed-loop piezo fast-steering-mirror control.

#v(0.15em)
#entry([*UCF Physics Department — Computational Soft Matter, Undergraduate Researcher*], [Fall 2026 – Present])
#grid(columns: (1fr,), [_Supervisor: Dr. Aniket Bhattacharya_])
- Developing distorted-wave ("dressed") Born theory for light scattering from core–corona particles (dense core, soft polymer brush): the core is treated exactly and each brush element to first order through the core's near field; reduces to the Debye equation at zero core contrast.
- Validated against exact coated-sphere Mie (cores 50–400 nm, index 1.1–1.5; error $<$#h(0.1em)1% vs. up to 60% for plain Born) and an exact 848-bead coupled-dipole Janus corona (0.1–0.3% vs. 7–20%). At first order the orientation-averaged signal sees only the radial corona profile, and depolarization arises only through the core's field.
- Extended Debye-equation code for $I(q)$ from molecular-dynamics trajectories (form factors, Guinier/Porod/Kratky, Percus–Yevick structure factors) and mapped where Rayleigh, Born, anomalous-diffraction and geometric-optics approximations fail vs. exact Mie.

#v(0.15em)
#entry([*UCF Physics Department — Undergraduate Research Assistant*], [March 2026 – Present])
#grid(columns: (1fr,), [_Physics Education Research — Dr. Zhongzhou Chen (NSF Award 2421299; Gates Foundation INV-076932)_])
- Built the #ln("https://github.com/jeebuscrossaint/estela")[ESTELA] Exam Builder (Rust/Tauri, Windows/macOS/Linux): up to 10 isomorphic exam versions with keys from a 1,200-problem bank. In a co-built LLM problem generator, replaced an LLM reviewer that missed all 3 self-contradicting keys in a 12-problem pilot with a deterministic check that derives each key (9/12 → 12/12 correct).
- Built a hybrid LLM-plus-code bank auditor: on 480 planted defects in 16 classes it matched a lone LLM judge's catch rate (92% vs. 93%) with a third of the false alarms (22% vs. 65%). Project materials are in use by external adopters following a faculty workshop.

#v(0.15em)
#entry([*#ln("https://github.com/jeebuscrossaint/CELERIS")[CELERIS] — RCWA Engine for Metalens Design (independent, sole author, AI-assisted)*], [June 2026 – Present])
- Directed AI-assisted development of a from-scratch rigorous coupled-wave analysis solver and metalens pipeline (C++23/CUDA, Python bindings, GDSII mask export). Matches Stanford S#super[4] to 7#sym.times#h(0.05em)10#super[-8] (TE) and grcwa to all quoted digits; reproduces published metalenses (Khorasaninejad et al., _Science_ 2016; Chen et al., _Nat. Nanotechnol._ 2018); CUDA far-field kernel 120–190× faster than the multithreaded CPU path.
- Measured 36 single-etch TiO#sub[2], GaN and Si#sub[3]N#sub[4] meta-atom libraries against the Presutti–Monticone delay–bandwidth bound (none exceeds it; libraries #sym.gt.eq 0.8 µm tall reach 29–55%), and showed the standard group-delay-span estimate overstates propagation-phase achromat aperture by up to #sym.tilde#h(0.1em)3×.

#v(0.15em)
#entry([*#ln("https://github.com/inconspicuous-buisness-venture/chameleon-testing")[FAU Grant-Funded AI Safety Research Project] (High School)*], [January 2024 – April 2025])
#grid(columns: (1fr,), [_Supervisor: Tucker Hindle, Florida Atlantic University_])
- Benchmarked 10 coherence and detection methods (GPT-2 perplexity, RoBERTa, BERT NSP, LSA, NLI, burstiness): GPT-2 perplexity separated coherent from incoherent text 3.35× (17.5 vs. 58.5), while BERT NSP carried no signal.
- Co-developed four evasion pipelines (iterative rewriting, tree search, 3,125-sequence list branching, reinforcement learning) and found a consistent quality–evasion tradeoff. Funded by an FAU Office of Undergraduate Research and Inquiry grant.

/* ── OTHER EXPERIENCE ── */
#section[OTHER EXPERIENCE]

#entry([*Secretary — National Society of Black Physicists (NSBP), UCF Chapter*], [2025 – Present])
- Organize weekly chapter meetings and keep minutes, records and member communications for a 33-member chapter.

#v(0.15em)
#entry([*Teaching Assistant — Calculus (High School)*], [August 2024 – May 2025])
- Held office hours and exam reviews and graded coursework for 70 university calculus students (10 h/week).

#v(0.15em)
#entry([*#ln("https://github.com/YamanDevelopment/AEV-Software")[Advanced Experimental Vehicles] — Programmer and Leader (High School)*], [November 2023 – May 2025])
- Created the team's telemetry repository and co-built a Raspberry Pi 5 stack streaming battery, GPS and camera data live over WireGuard. 2nd Place, Cruiser Division, 2024 Solar Car Challenge; Lockheed Martin Award for "Highest Level of Engineering Excellence."

/* ── SKILLS ── */
#section[TECHNICAL SKILLS]

*Computational:* N-body integration, Monte Carlo uncertainty propagation, inverse problems & phase retrieval, scattering theory (Mie, distorted-wave Born, coupled-dipole, Debye equation), RCWA, PyTorch (U-Net), NumPy/SciPy, FFT & signal processing

*Instrumentation:* interferometric alignment, tunable IR laser and motorized polarization control, GPIB/VISA, INDI, GigE Vision cameras, FITS & GDSII formats

*Languages & Tools:* C/C++, CUDA, Python, Shell, LaTeX/Typst; Linux (incl. embedded kernel bring-up on NVIDIA Jetson), Git, CMake, Ansible, Qt/PySide6
