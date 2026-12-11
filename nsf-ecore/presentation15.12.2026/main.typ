#import "@preview/touying:0.8.0": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.fancy : *
#show: show-theorion

#import "lib.typ": *

#include( "style.typ" )

#show outline.entry: it => link(
  it.element.location(),
  it.indented(it.prefix(), it.body()),
)

#show outline.entry.where(level: 1): it => {
  v(12pt, weak: false)
  strong(it)
}

#show: stargazer-theme.with(
  aspect-ratio: "4-3",
  config-common(
    new-section-slide-fn: none,
    frozen-counters: ( theorem-counter, )
  ),
  config-info(
    title: [Quantum Error-Correction using Stabalizer Codes over Small Fields],
    author: [Alec S. Zabel-Mena],
    date: datetime.today().display("[day padding:none] [month repr:long] [year]"),
    institution: [Universidad de Puerto Rico, Río Piedras],
    logo: image("figures/logos/uprrp-logo.png"),
  ),
  progress-bar: false,
)

#title-slide()

== Outline <touying:hidden>
#components.adaptive-columns(outline(title: none, indent: 1em))

= Motivation and Background

#pause

#text(size:50pt)[*1. Why quantum computers?*]

#pause

#text(size:50pt)[*2. Why quantum error-correction?*]

#pause

#text(size:50pt)[*3. What codes are good for quantum error-correction?*]

#pagebreak()

#text(size:50pt)[*Why quantum computers?*]

- Quantum computers and general quantum computers represent the next
  frontier in computation and scientific discovery. #pause

- Quantum computing has consequences for fields concering:
  cryptography, _coding theory_, computability theory, etc. #pause
  - Several cryptographic algorithms secure by classical standards
    (RSA, ECC, `ed25519`, etc.) are broken by quantum cryptanalytic
    methods (requiring a sufficiently capable quantum computer). #pause
  - A sufficiently capable quantum computer has yet to be
    built#pause, but why wait?

 #pause

- Several open problems with ramifications in cryptography have
  already been "resolved" (RH, GRH, ERH, etc.) using AI, and hence
  attention should be directed to quantum computers.

#pagebreak()

#text(size:50pt)[*Why quantum error-correction?*]

- Classical computers and classical communications technology
  require error-correcting codes to be able to function as intended.
  #pause The same is true for quantum computers.

- Information in classical computers is represented using bits:
  either a `0` or a `1`.
  - Errors introduced in communications channels can change bits, we
    need error-correcting codes to detect and correct them.

- Information in quantum computers is represented using _$q$-bits_: A
  state-space represented by $bra(0)$ and $bra(1)$.
  - Errors introduced in quantum communication channels are now more
    complex and difficult to correct.

#pagebreak()

#text(size:50pt)[*What codes are good for quantum error-correction?*]

- We propose some codes that can be considered for use in quantum
  error-correction.

  #pause

- We briefly discuss _Go-Up_ codes, as well as certain algebraic
  geometry codes.

  #pause

- We propose certain _Quantum stabalizer_ codes constructed using
  algebraic methods as good codes for use in quantum
  error-correction.

== Some Quantum Mechanics

- For $q$-bits, we work in $CC^n$, denoted $Hc(CC)$; #pause this is a
  Hilbert Space.

  #pause

- The state of a particle is reperesented by the vector $bra(psi) in
  Hc(CC)$.

- If the state of a particle $bra(psi)$ is measured, the state of
  the particle changes to $bra(omega)$ with probability $P(omega)$.

#pagebreak()

#figure(
  caption: [$q$-bits represented as Quantum statespace in $Hc(CC)$],
  image( "figures/qbit.svg", height: 5in, width: 5in )
)<figure1>

== Coding Theory Background

#definition[
  An _$[n,k]$-linear code_ $Cs$ is a $k$-dimensional linear subspace
  of an $n$-dimensional vector space $V$.
]<definition1>

#pause

- We consider take codes in $V=FF_q$, where $q=p^n$ and $p=2,3$.

#pause

#definition[
  We define the _hamming distance_ of two codewords $x,y in Cs$
  to be $ d(x,y)=|{i : x_i-y_i != 0}| $
  We define the _minimum distance_ of $Cs$ to be: $d=min_(x,y in
  com(Cs, {0})){d(x,y)}$, and we call $Cs$ an
  _$[n,k,d]$-linear code_.
]<definition2>

#pause

#definition[
  We calla code $Cs$ _$t$-error correcting_ if $d >= 2t+1$ for
  some $t in ZZ^+$.
]<definition2>

== Codes from Algebraic Geometry

= Go-Up Codes

= Quantum Stabalizer Codes
== Hermitian and Trace-Hermitian Self-Orthogonal Codes
== Self-Orthogonal Hyperbolic Codes

= Acknowlegements

Alec S. Zabel-Mena's work is supported by the NSF EPSCoR grant: _RII
E-Core: Research Infrastructure for AI-based Sustainable STEM
Technologies in Puerto Rico_ (award no. 2539413), PI: Vidya Manian,
Ph.D. and Co-PI: Heeralal Janwa, Ph.D.

The content presented here is solely the responsibility of the
author and does not necessarily represent the official views of NSF.
