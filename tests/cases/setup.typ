// Other ways to choose the style, and places citations can appear.
#import "@preview/smooth-pandoc:0.1.0": *
#set page(width: 30cm, height: auto)
#show: smooth-pandoc.with(labels: ("S.": "page"))
#outline()
= Head #pc[@doe99, p. 3]
#figure([x], caption: [Cap #pct[@doe99]])

A #pc[_see_ @doe99, p. 3--5] B #pc("[@doe99, pp. 319--320]") C #pc[@doe99, S. 12]

D #pc[
  see @doe99, p. 2;
  @smith2004
] E #pc-items(<doe99>, item(<smith2004>, locator: 4, label: "chapter"))

F #set cite(style: bytes(read("/tests/styles/apa.csl")))
G #pc[-@doe99, p. 3]

// The style is given to `bibliography` itself, not through a set rule.
#bibliography(path("/tests/refs.bib"), style: path("/tests/styles/apsa.csl"))
