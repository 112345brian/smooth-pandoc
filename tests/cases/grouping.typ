// Works written side by side, and year letters when the author is hidden.
#import "@preview/smooth-pandoc:0.1.0": *
#set page(width: 40cm, height: auto)
#show: smooth-pandoc
#set bibliography(style: path("/tests/styles/" + sys.inputs.at("style", default: "apsa") + ".csl"))

pc: #pc[@doe99 @smith2004] | #pc[@doe99[p. 3] @smith2004[p. 4]] | #pc[see @doe99, p. 3 @smith2004] | #pc("[@doe99 @smith2004]")

bracket: @doe99[p. 3 @smith2004[p. 4]]

pct: #pct[@doe99[p. 3] @smith2004] | #pct("@doe99 @smith2004")

words stay put: #pc[@doe99, cf. @smith2004]

different authors: @twin1[p:] and @twin2[p:p. 3] | #pc("[-@twin1, p. 3]") #pc("[-@twin2, p. 3]")

same author: @pair1[p:] and @pair2[p:] | @pair1 | @pair2

empty brackets: @doe99[] | #cite(<doe99>, supplement: []) | #cite(<doe99>, form: "prose", supplement: [])

#bibliography(path("/tests/refs.bib"))
