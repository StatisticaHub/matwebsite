/** Presentation-only normalisation. Never alter mathematical commands or code samples. */
export function formatAcademicDisplayMath(content:string):string {
  const lines=content.split("\n");
  let fence:{char:string;length:number}|null=null;
  return lines.map(line=>{
    const marker=line.match(/^ {0,3}(`{3,}|~{3,})(.*)$/);
    if(marker){
      if(!fence)fence={char:marker[1][0],length:marker[1].length};
      else if(marker[1][0]===fence.char&&marker[1].length>=fence.length&&!marker[2].trim())fence=null;
      return line;
    }
    if(fence||/^ {4}|^\t/.test(line))return line;
    // Put one-line display equations on separate Markdown lines; do not touch inline math.
    const math=line.match(/^ {0,3}\$\$([^$\n]+)\$\$[ \t]*$/);
    return math?`\n$$\n${math[1].trim()}\n$$\n`:line;
  }).join("\n");
}
export function academicSectionKind(title:string|null|undefined):string{
  const t=(title??"").toLowerCase();
  if(/exercise|practice|checkpoint|self.check|question|challenge/.test(t))return "practice";
  if(/example|application|case study|demonstration/.test(t))return "example";
  if(/proof|derivation/.test(t))return "proof";
  if(/definition|theorem|proposition|formal|key result/.test(t))return "theory";
  if(/summary|recap|takeaway|revision/.test(t))return "summary";
  return "reading";
}
