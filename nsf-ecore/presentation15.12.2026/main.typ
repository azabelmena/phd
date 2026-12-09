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
== Some Quantum Mechanics
== Coding Theory Background

#definition[
  An _$[n,k]$-linear code_ $scr(C)$ is a linear subspace of a vector
  space $V$.
]<definition1>

#pause

- We will take codes in $V=FF_q$, where $q=p^r$ and $p=2,3,4$.

#pause

#definition[
  We define the _hamming distance_ of two codewords $x,y in scr(C)$
  to be $ d(x,y)=|{i : x_i-y_i != 0}| $
  We define the _minimum distance_ of $scr(C)$ to be: $d=min_(x,y in
  com(scr(C), {0})){d(x,y)}$, and we call $scr(C)$ an
  _$[n,k,d]$-linear code_.
]<definition2>

#pause

#definition[
  We calla code $scr(C)$ _$t$-error correcting_ if $d >= 2t+1$ for
  some $t in ZZ^+$.
]<definition2>

== Algebraic Geometry Codes

= Go-Up Codes

= Quantum Stabalizers Codes
== Hermitian and Trace-Hermitian Self-Orthogonal Codes
== Self-Orthogonal Hyperbolic Codes
