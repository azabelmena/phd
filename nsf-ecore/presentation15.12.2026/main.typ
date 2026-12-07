#import "@preview/touying:0.8.0": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.fancy : *
#show: show-theorion

#include( "style.typ" )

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

= Background
== Coding Theory Background

#definition[
  An _$[n,k]$-linear code_ $scr(C)$ is a linear subspace of a vector
  space $V$.
]<definition1.1.1>

#pause

#theorem[
  If an $[n,k]$-linear code $scr(C)$ has minimum distance $d$, then
  it can correct at most $t$-errors, where:
  $
    d >= 2 t+1
  $<equation1>
]<theorem1.1.2>
#proof[
  Because I said so!
]

#pause

#example[I'm an example]

== Algebraic Geometry Codes

= Go-Up Codes

= Quantum Stabalizers Codes
== Hermitian and Trace-Hermitian Self-Orthogonal Codes
== Self-Orthogonal Hyperbolic Codes
