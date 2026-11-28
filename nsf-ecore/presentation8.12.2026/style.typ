#import "@preview/touying:0.8.0": *
#import "@preview/theorion:0.6.0": *
#import cosmos.fancy : *

#set-primary-border-color(rgb("#ea233a"))
#set-primary-body-color(rgb("#ea233a").lighten(95%))
#set-primary-symbol[]

#set-secondary-border-color(rgb("#ea233a"))
#set-secondary-body-color(rgb("#ea233a").lighten(95%))
#set-secondary-symbol[]

#set-tertiary-border-color(rgb("#ea233a"))
#set-tertiary-body-color(rgb("#ea233a").lighten(95%))
#set-tertiary-symbol[]

#set-quaternary-border-color(green.darken(25%))
#set-quaternary-body-color(green.lighten(95%))
#set-quaternary-symbol[]

#set-fancy-radius(10pt)

#set-inherited-levels(1)
#set-theorion-numbering("1.1")

#set-qed-symbol[#smallcaps(text(font: "Spectral", "qed."))]

#set text( font: "Spectral" )
#set heading( numbering: "1.1." )
#show outline.entry: it => link(
  it.element.location(),
  it.indented( it.prefix(), it.body() )
)
