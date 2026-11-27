#import "@preview/touying:0.8.0": *
#import themes.stargazer: *

#import "@preview/theorion:0.6.0": *
#import cosmos.clouds: *

#import "@preview/numbly:0.1.0": numbly

#show: stargazer-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Quantum Error-Correction using Stabalizer Codes over
    Small Fields],
    author: [Alec S. Zabel-Mena],
    date: datetime.today().display("[day] [month repr:long] [year]"),
    institution: [Universidad de Puerto Rico, Río Piedras],
    logo: emoji.school,
  ),
)

#set heading( numbering: numbly( "{1}.", default: "1.1" ) )

#title-slide()

== Outline
#components.adaptive-columns( outline( title: none, indent: 1em ) )

= Background
== Coding Theory Background
== Algebraic Geometry Codes

= Go-Up Codes

= Quantum Stabalizers Codes
== From Hermitian and Trace-Hermitian Self-Orthogonal Codes
== From Self-Orthogonal Hyperbolic Codes
