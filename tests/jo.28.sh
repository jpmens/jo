# := operator, and := inside values
tmpd=`mktemp -d`
trap 'rm -rf "$tmpd"' 0 1 2 15
echo '{"a":1}' > "$tmpd/child@1.json"

${JO:-jo} files:="$tmpd/child@1.json"
${JO:-jo} a:b:="$tmpd/child@1.json"
${JO:-jo} msg="x := y" expr=b:=c
