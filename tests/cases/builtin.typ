// Built-in style names: everything that needs no CSL file still works.
#import "@preview/smooth-pandoc:0.1.0": *
#set page(width: 30cm, height: auto)
#set cite(style: "apa")

A #pc[@doe99, p. 3] B #pct[@doe99] C #pc[see @doe99, p. 3; @smith2004] D
#nocite[@doe99b]

#show: smooth-pandoc

Native: @doe99[p. 3] | @doe99[see @, p. 3] | @doe99[p:] | @doe99[p:p. 3] | #cite(<doe99>, form: "prose", supplement: [p. 3]) | @doe99 @smith2004[p. 3]

#bibliography(path("/tests/refs.bib"))
