#import "@preview/touying:0.8.0": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.fancy : *
#show: show-theorion

#import "@preview/czbloch:0.1.0"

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

= Motivation

#pause

#text(size:50pt)[*1. Why quantum computers?*]

#pause

#text(size:50pt)[*2. Why quantum error-correction?*]

#pause

#text(size:50pt)[*3. What codes are good for quantum error-correction?*]

#pagebreak()

#text(size:50pt)[*Why quantum computers?*] #pause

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

#text(size:50pt)[*Why quantum error-correction?*] #pause

- Classical computers and classical communications technology
  require error-correcting codes to be able to function as intended.
  #pause The same is true for quantum computers. #pause

- Information in classical computers is represented using bits:
  either a `0` or a `1`. #pause
  - Errors introduced in communications channels can change bits, we
    need error-correcting codes to detect and correct them. #pause

- Information in quantum computers is represented using _$q$-bits_: A
  state-space represented by $bra(0)$ and $bra(1)$. #pause
  - Errors introduced in quantum communication channels are now more
    complex and difficult to correct.

#pagebreak()

#text(size:50pt)[*What codes are good for quantum error-correction?*] #pause

- We propose _Quantum stabalizer_ codes constructed built on
  algebraic geometry codes as good codes for use in quantum
  error-correction. #pause Among these codes we propose: #pause
  - Hermitian and Trace-Hermitian Self Orthogonal codes. #pause
  - Self Orthogonal Hyperbolic Codes.

= Background
== Some Quantum Mechanics

- For $q$-bits, we work in $CC^n$; #pause this is a
  Hilbert Space.

  #pause

- The state of a particle is reperesented by the vector $bra(psi) in
  CC^n$.

  #pause

- If the state of a particle $bra(psi)$ is measured, the state of
  the particle changes to $bra(omega)$ with probability $P(omega)$.

#pagebreak()

#figure(
  caption: [A $q$-bit (red arrow) represented as Quantum statespace in $CC^n$],
  czbloch.bloch(
    length: 1.5in,
    radius: 1.5,
    phi: 45deg,
    theta: 45deg,
    show-axis: true,
    sphere-style: "circle",
    angle-labels: false,
    state-color: rgb("#ea233a")
  )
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
]<definition3>

#pagebreak()

= Quantum Stabalizer Codes

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  A _$q$-ary quantum code_ $Q$ of _length_ $n$ is a $q^k$-dimensional
  subspace of $C^(q^n)$.
]<definition3>

For $a,b in FF_q$, define the following unitary operators on $CC^q$: #pause
- $U_(a)bra(x)=bra(x+a)$. #pause
- $V_(b)bra(x)=w^tr(b x)bra(x)$, where $w in FF_q$ is a primitive element. #pause
- $E_(a b)bra(x)=U_(a)V_(b)bra(x)=w^tr(b x)bra(x+a)$. #pause

Letting $a=(a_1, ..., a_n) in FF_q^n$, and writing $U_a=U_(a_1)
otimes ... otimes U_(a_n)$, the set: $ BB_n(q) = {E_(a b)=U_(a)V(b)
: a,b in FF_q^n} $ is a good error-basis for $CC^(q^n)$.

#pagebreak()

#definition[
  We define the _error-group_ associated with nice error-basis
  $BB_n(q)$ to be the group: $ xi_n={w^(r)E_(a b) : a,b in FF_q^n, r
  in FF_p} $
]<definition>

- The error-group associated with $BB_n(q)$ is a finite group of
  order $p q^(2n)$.

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $SS <= xi_n$ a subgroup of the error-group. We define the
  _$q$-ary stabilizer code_ to be:
  $
  Q = inter.big_(E_(a b) in SS){bra(v) in C^(q^n) : E_(a
  b)bra(v)=bra(v)}
  $
]

== Hermitian and Trace-Hermitian Self-Orthogonal Codes

- Let $x=a+delta b, y=c+delta d in FF_(q^2)^n$, and let $tr:F_(q^2)
  -> FF_q$ be the trace of $FF_(q^2)$ over $FF_q$. #pause

#definition[
  For $x,y in FF_(q^2)^n$, we define the _Hermitian inner product_ to
  be: $ x dot_H y = sum_(i)(x_i bar(y_i)) $
]<definition1>

#definition[
  For $x,y in FF_(q^2)^n$, we define the _Trace Hermitian inner product_ to
  be: $ x dot_(T H) y = tr(x dot_H y) $
]<definition2>

#pagebreak()

- Recall that the _dual_ of an $[n,k]$-code $Cs$ is defined to be:
  $ Cs^perp={y in FF_q^n : inner(x,y)=0 " for all " x in Cs} $
  where $inner(dot, dot)$ is an associated inner product on $FF_q$.

- A code $Cs$ is said to be _self orthogonal_ if
  $Cs cc Cs^(perp)$.

#definition[
  Let $Cs$ be an $[n,k]$-code. We define the _Hermitian orthogonal_ code
  of $Cs$ to be:
  $ Cs^(perp H) = {y in FF_(q^2)^n : x dot_H y=0 " for all " x in Cs} $
  We define the _Trace-Hermitian orthogonal code_ of $Cs$ to be:
  $ Cs^(perp T H) = {y in FF_(q^2)^n : x dot_(T H) y=0 " for all " x in Cs} $
]

- One can obtain Hermitian and Trace-Hermitian self orthogonal codes
  by observing standard linearity and subcode conditions @janwa-piñero-arrieta2022.

#pagebreak()

== Self-Orthogonal Hyperbolic Codes

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $V={P_1, P_2, ..., P_n} cc FF_q^m$ and $F$ an $FF_q$-linear
  subspace of polynomials. The _affine variety code_ is defined as:
  $ C(V,F) = {(f(P_1), ..., f(P_n)) : f in F} $
]<definition4>

#pause

- The affine variety code is an example of an _algebraic geometry_
  code. These codes are also good candidates for use un public key
  cryptosystems @janwa-moreno1995.

#pagebreak()

- We can study properties of algebraic curves and their associated
  algebraic geometry codes by ordering the monomials of the
  representing polynomials.

#definition[Cox, Little, & O'Shea @cox-little-oshea1991][
  Let $I$ be an ideal of $FF_q[x,y]$, and suppose that $prec$ is a
  monomial ordering on $FF_q[x,y]$. Let $"lt"_(prec)(I)$ the set of
  all monomials which are the leading term of some $f in I$. Then
  _Normal basis_ for $I$ under $prec$ is: $ Delta_(prec)(I) = {x^i y^j
  : x^i y^j in.not "lt"_(prec)(T)}$
]

#proposition[The Footprint Bound @geil-hoholdt2000][
  Let $V$ be a finite subset of points of $FF_q^2$. Let $I$ be an
  ideal of $FF_q[x,y]$ such that $f(x_i,y_i)=0$ for all $(x_i,y_i)
  in V$. Then $|V| <= |Delta_(prec)(I)|$
]

#pagebreak()

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $V={(alpha, beta) in FF_q^2 : f(alpha)=g(beta) " for " f,g in
  FF_(q)[x]}$, and let
  $ H(delta)={x^i y^j : (i+1)(j+1) <= delta-q, i<n/deg(g), j<deg(g)} $
  We call the $[n=|V|, k=n-|H(delta)|, d >= delta]$-code $C(V, H(delta))^perp$ the
  _Hyperbolic code_.
]<definition4>

#pause

- One can construct (Hermitian, or trace-Hermitian)self-orthogonal hyperbolic
codes using an algorithm.

= Acknowlegements

Alec S. Zabel-Mena's work is supported by the NSF EPSCoR grant: _RII
E-Core: Research Infrastructure for AI-based Sustainable STEM
Technologies in Puerto Rico_ (award no. 2539413), PI: Vidya Manian,
Ph.D. and Co-PI: Heeralal Janwa, Ph.D.

The content presented here is solely the responsibility of the
author and does not necessarily represent the official views of NSF.

#pagebreak()

#bibliography( style: "ieee", "references.bib" )
