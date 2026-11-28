#import "@preview/touying:0.8.0": *
#import "./stargazer.typ" : *

#import "@preview/theorion:0.6.0": *
#import cosmos.clouds: *
#show: show-theorion

#show: stargazer-theme.with(
  aspect-ratio: "4-3",
  config-common( new-section-slide-fn: none ),
  config-info(
    title: [Quantum Error-Correction using Stabalizer Codes over Small Fields],
    author: [Alec S. Zabel-Mena],
    date: datetime.today().display("[day] [month repr:long] [year]"),
    institution: [Universidad de Puerto Rico, Río Piedras],
    logo: image("figures/logos/uprrp-logo.png"),
  ),
  progress-bar: false,
)

#set text( font: "Spectral" )
#set heading( numbering: "1.1." )
#show outline.entry: it => link(
  it.element.location(),
  it.indented( it.prefix(), it.body() )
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

#theorem[
  If an $[n,k]$-linear code $scr(C)$ has minimum distance $d$, then
  it can correct at most $t$-errors, where:
  $
    d >= 2 t+1
  $<equation1>
]<theorem1.1.2>

== Algebraic Geometry Codes

= Go-Up Codes

= Quantum Stabalizers Codes
== Hermitian and Trace-Hermitian Self-Orthogonal Codes
== Self-Orthogonal Hyperbolic Codes
