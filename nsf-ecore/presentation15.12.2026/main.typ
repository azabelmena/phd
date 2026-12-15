#import "@preview/touying:0.8.1": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.fancy : *
#show: show-theorion

#import "lib.typ": *

#include( "style.typ" )

#set-inherited-levels(0)
#set-theorion-numbering("1.")
#set text( size: 10pt, font: "Spectral" )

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
    frozen-counters: (theorem-counter,)
  ),
  config-info(
    title: [Quantum Error-Correction using Stabalizer Codes over Small Fields],
    author: [
      _Alec S. Zabel-Mena_,
      Heeralal Janwa, Ph.D.
    ],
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

#text(size:50pt)[*1. Why quantum computers?*] #pause

#text(size:50pt)[*2. Why quantum error-correction?*] #pause

#text(size:50pt)[*3. What codes are good for quantum
error-correction?*]

#pagebreak()

#text(size:50pt)[*Why quantum computers?*] #pause

- Quantum computers and general quantum computers represent the next
  frontier in computation and scientific discovery. #pause

- Quantum computing has consequences for fields concering:
  cryptography, _coding theory_, computability theory, etc.
  - Several cryptographic algorithms secure by classical standards
    (RSA, ECC, `ed25519`, etc.) are broken by quantum cryptanalytic
    methods (requiring a sufficiently capable quantum computer).
  - A sufficiently capable quantum computer has yet to be
    built, but why wait? #pause

- Several open problems with ramifications in cryptography have
  already been "resolved" (RH, GRH, ERH, etc.) using AI, and hence
  attention should be directed to quantum computers.

#pagebreak()

#text(size:50pt)[*Why quantum error-correction?*] #pause

- Classical computers and classical communications technology
  require error-correcting codes to be able to function as intended.
  The same is true for quantum computers. #pause

- Information in classical computers is represented using bits:
  either a `0` or a `1`.
  - Errors introduced in communications channels can change bits, we
    need error-correcting codes to detect and correct them. #pause

- Information in quantum computers is represented using _$q$-bits_: A
  state-space represented by $bra(0)$ and $bra(1)$.
  - Errors introduced in quantum communication channels are now more
    complex and difficult to correct.

#pagebreak()

#text(size:50pt)[*What codes are good for quantum error-correction?*] #pause

- _Quantum stabilizer_ codes built on
  algebraic geometry codes as good codes for use in quantum
  error-correction. We propose:
  - Hermitian and Trace-Hermitian Self Orthogonal codes.
  - Self Orthogonal Hyperbolic Codes.

= Background
== Some Quantum Mechanics

- For $q$-bits, we work in the Hilbert space $CC^n$.

- The state of a particle is reperesented by the vector $bra(psi) in
  CC^n$.

- If the state of a particle $bra(psi)$ is measured, the state of
  the particle changes to $bra(omega)$ with probability $P(omega)$.

#pagebreak()

#figure(
  caption: [(_The Bloch Sphere_) A $q$-bit represented as Quantum statespace in $CC^n$],
  image( "figures/qbit.svg" )
)<figure1>

== Coding Theory Background

#definition[
  An _$[n,k]$-linear code_ $Cs$ is a $k$-dimensional linear subspace
  of an $n$-dimensional vector space $V$.
]<definition1>

- We consider take codes in $V=FF_q$, where $q=p^n$ and $p=2,3$.



#definition[
  We define the _hamming distance_ of two codewords $x,y in Cs$
  to be $ d(x,y)=|{i : x_i-y_i != 0}| $
  We define the _minimum distance_ of $Cs$ to be: $d=min_(x,y in
  com(Cs, {0})){d(x,y)}$, and we call $Cs$ an
  _$[n,k,d]$-linear code_.
]<definition2>

#pagebreak()

#definition[
  A code $Cs$ is called _$t$-error correcting_ if $d >= 2t+1$ for
  some $t in ZZ^+$.
]<definition3>



#definition[
  The _dual_ of an $[n,k]$-code $Cs$ is defined to be:
  $ Cs^perp = {y in FF_q^n : inner(x,y)=0 " for all " x in Cs} $
  where $inner(dot, dot)$ is an inner product on $FF_q^n$.
]<definition4>

#pause

- The usual dual code is taken under the Euclidean inner product:
  $ inner(x,y)=sum_(i)x_i y_i $ #pause
- We an define different types of duals of codes under different
  inner products. The dual of a code is important for the
  concept of "self-orthogonality" of a code
  @janwa-piñero-arrieta2022.

#pagebreak()

= Quantum Stabalizer Codes

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  A _$q$-ary quantum code_ $Q$ of _length_ $n$ is a $q^k$-dimensional
  subspace of $CC^(q^n)$.
]<definition5>

For $a,b in FF_q$, define the following unitary operators on $CC^q$:
- $U_(a)bra(x)=bra(x+a)$.
- $V_(b)bra(x)=w^tr(b x)bra(x)$, where $w in FF_q$ is a primitive element.
- $E_(a b)bra(x)=U_(a)V_(b)bra(x)=w^tr(b x)bra(x+a)$.

Letting $a=(a_1, ..., a_n) in FF_q^n$, and writing $U_a=U_(a_1)
otimes ... otimes U_(a_n)$, the set:
$ BB_(n)(q) = {E_(a b)=U_(a)V(b): a,b in FF_q^n} $
is a good error-basis for $CC^(q^n)$.

#pagebreak()

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  We define the _error-group_ associated with nice error-basis
  $BB_(n)(q)$ to be the finite group:
  $ xi_n={w^(r)E_(a b) : a,b in FF_q^n, r in FF_p} $
  of size $p q^(2n)$
]<definition6>

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $SS <= xi_n$ a subgroup of the error-group. We define the
  _$q$-ary stabilizer code_ to be:
  $
  Q = inter.big_(E_(a b) in SS){bra(v) in C^(q^n) : E_(a
  b)bra(v)=bra(v)}
  $
]<definition7>

#pagebreak()

- Let $"SZ"(xi_n)$ be the group generated by $SS$ and the center of
  $xi_n$.

#proposition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Suppose that $SS$ is the stabilizer group of a stabilizer code $Q$
  of $dim Q>1$. An error $E$ in $xi_n$ is detectible by the quantum
  code $Q$ if and only if $E$ is an element of $"SZ"(xi_n)$, or $E$
  does not belong to the centralizer of $SS$ in $xi_n$.
]<propisition8>

- Stabilizer codes with a given stabilizer can detect all errors in
  $xi_n$ that are scalar multiples of elements in $SS$, or that do
  not commute with some element of $SS$.

#pagebreak()

- For $x=a alpha+b alpha^q, y=c alpha+d alpha^q in FF_(q^2)^n$,
  define:
  $
    x ast_alpha y =
    tr((inner(x,y^q)-inner(x^q,y))/(alpha^(2q)-alpha^2)) =
    tr(inner(b,c)-inner(a,d))
  $

  #theorem[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
    An $[n,k,d]$ quantum stabilizer code exists if and only if there
    exists an additive subcode $D$ of $FF_(q^2)^n$ of cardinality
    $q^n/q^k=q^(n-k)$ such that $D$ is $ast_alpha$-self-orthogonal
    and the weight of $com(D^(perp alpha),D)$ is $d$ if $k>0$ and
    the weight of $D^(perp alpha)$ is $d$ if $k=0$.
  ]

== Hermitian and Trace-Hermitian Self-Orthogonal Codes

- Let $x=a+delta b, y=c+delta d in FF_(q^2)^n$, and let $tr:F_(q^2)
  -> FF_q$ be the trace of $FF_(q^2)$ over $FF_q$.

#definition[
  For $x,y in FF_(q^2)^n$, we define the _Hermitian inner product_ to
  be: $ inner(x,y)_H = sum_(i) x_i bar(y_i) $
]<definition8>

#definition[
  For $x,y in FF_(q^2)^n$, we define the _trace Hermitian inner product_ to
  be: $ inner(x,y)_(tr H) = tr inner(x,y)_H $
]<definition9>

#pagebreak()

#definition[
A code $Cs$ is said to be _self orthogonal_ if  $Cs cc Cs^(perp)$.
]<definition10>

#definition[
  Let $Cs$ be an $[n,k]$-code. We define the _Hermitian orthogonal_ code
  of $Cs$ to be:
  $ Cs^(perp H) = {y in FF_(q^2)^n : inner(x,y)_H=0 " for all " x in Cs} $
  We define the _Trace-Hermitian orthogonal code_ of $Cs$ to be:
  $ Cs^(perp T H) = {y in FF_(q^2)^n : inner(x,y)_(tr H)=0 " for all " x in Cs} $
]<definition11>

#pause

- One can obtain Hermitian and Trace-Hermitian self orthogonal codes
  by observing standard linearity and subcode conditions @janwa-piñero-arrieta2022.

== Self-Orthogonal Hyperbolic Codes

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $V={P_1, P_2, ..., P_n} cc FF_q^m$ and $F$ an $FF_q$-linear
  subspace of polynomials. The _affine variety code_ is defined as:
  $ C(V,F) = {(f(P_1), ..., f(P_n)) : f in F} $
]<definition12>

#pause

- The affine variety code is an example of an _algebraic geometry_
  code. These codes are also good candidates for use un public key
  cryptosystems @janwa-moreno1995.

#pause

- We can study properties of algebraic curves and their associated
  algebraic geometry codes by ordering the monomials of the
  representing polynomials.

#pagebreak()

#definition[Cox, Little, & O'Shea @cox-little-oshea1991][
  Let $I$ be an ideal of $FF_(q)[x,y]$, and suppose that $prec$ is a
  monomial ordering on $FF_(q)[x,y]$. Let $"lt"_(prec)(I)$ the set of
  all monomials which are the leading term of some $f in I$. Then
  _Normal basis_ for $I$ under $prec$ is: $ Delta_(prec)(I) = {x^i y^j
  : x^i y^j in.not "lt"_(prec)(T)}$
]<definition13>

#proposition[The Footprint Bound @geil-hoholdt2000][
  Let $V$ be a finite subset of points of $FF_q^2$. Let $I$ be an
  ideal of $FF_(q)[x,y]$ such that $f(x_i,y_i)=0$ for all $(x_i,y_i)
  in V$. Then $|V| <= |Delta_(prec)(I)|$
]<definition14>

#pagebreak()

#definition[Janwa, Piñero, & Arrieta @janwa-piñero-arrieta2022][
  Let $V={(alpha, beta) in FF_q^2 : f(alpha)=g(beta) " for " f,g in
  FF_(q)[x]}$, and let
  $ H(delta)={x^i y^j : (i+1)(j+1) <= delta-q, i<n/deg(g), j<deg(g)} $
  We call the $[n=|V|, k=n-|H(delta)|, d >= delta]$-code $C(V, H(delta))^perp$ the
  _Hyperbolic code_.
]<definition15>

#pagebreak()

- One can construct (Hermitian, or trace-Hermitian) self-orthogonal hyperbolic
  codes using an algorithm @janwa-piñero-arrieta2022.

#pause

- We propose finding an implementation for algorithm 1 of
  @janwa-piñero-arrieta2022 in the `SAGE` mathematics software.

#pause

- We propose using our implementation to find binary ($q=2$) and
  quaternary ($q=4$) trace codes from hyperbolic codes. We expand on
  the results found in @janwa-piñero-arrieta2022.

= Acknowlegements

Alec S. Zabel-Mena's work is supported by the NSF EPSCoR grant: _RII
E-Core: Research Infrastructure for AI-based Sustainable STEM
Technologies in Puerto Rico_ (award no. 2539413), PI: Vidya Manian,
Ph.D. and Co-PI: Heeralal Janwa, Ph.D.

The content presented here is solely the responsibility of the
author and does not necessarily represent the official views of NSF.

#pagebreak()

#bibliography( style: "ieee", "references.bib" )
