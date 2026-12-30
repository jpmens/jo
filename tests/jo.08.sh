# data from file: text
${JO:-jo} program="jo" authors=@${srcdir:=.}/tests/jo-creator.txt
${JO:-jo} foo="bar" baz=@/dev/null
echo | ${JO:-jo} newline=@-
