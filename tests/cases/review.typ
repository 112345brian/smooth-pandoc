// Regressions found in review.
#import "@preview/smooth-pandoc:0.1.0": *
#set page(width: 40cm, height: auto)
#show: smooth-pandoc
#set bibliography(style: path("/tests/styles/" + sys.inputs.at("style", default: "apsa") + ".csl"))
#set heading(numbering: "1.")

= Heading <sec>

refs inside: @doe99[p. 3, see @fig] | @doe99[p. 3, cf. @smith2004] | #cite(<doe99>, supplement: [p. 3, see @fig])

links: @doe99[p. 3, #link("https://example.org/x")[online version]] | @doe99[p. 3, https://example.org/y] | @doe99[p. 3, #link("mailto:j@example.org")]

e-mail: #pc("[see jane@doe99.org, then @doe99, p. 3]") | @doe99[p. 3; write bob\@example.org]

own footnote#footnote[plain @doe99 and @doe99[p. 3] and #cite(<smith2004>)]

+ a
#nocite[@lewis86]
+ b

#[
  #set cite(form: "prose")
  set prose: @doe99[see @, p. 3] | @doe99[p. 3]
]

#[
  #show: smooth-pandoc.with(bare: "in-text")
  #set ref(supplement: none)
  bare: @doe99 | @doe99[]
]

#figure([x], caption: [c]) <fig>

#bibliography(path("/tests/refs.bib"))
