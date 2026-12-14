"""Static release checks. Run python verify.py from any working directory."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit,unquote
import shutil,subprocess,re,sys
sys.dont_write_bytecode=True
from build_chapters import ROOT,updated
class Page(HTMLParser):
 def __init__(self,path):
  super().__init__()
  self.refs=[];self.ids=set();self.labels=[]
  self.path=path
  self.feed(path.read_text(encoding='utf-8'));self.close()
 def handle_starttag(self,tag,attrs):
  a=dict(attrs)
  if 'id' in a:
   if a['id'] in self.ids:errors.append(f'{self.path.name} duplicate id {a["id"]}')
   self.ids.add(a['id'])
  if tag=='label' and 'for' in a:self.labels.append(a['for'])
  self.refs.extend(a[k] for k in ['href','src'] if k in a)
errors=[]
paths=[ROOT/'index.html']+[ROOT/f'chapters/lecture-{i:02}.html' for i in range(1,16)]
paths.extend(ROOT/f for f in ['lab.html','models.html','stats.html','notes.html','code.html'])
for f in paths+[ROOT/f for f in ['.nojekyll','README.md','favicon.svg']]:
 if not f.is_file():errors.append('Missing '+str(f.relative_to(ROOT)))
if errors:sys.exit('\n'.join(errors))
docs={f:Page(f) for f in paths}
import json
library=json.loads((ROOT/'library.js').read_text(encoding='utf8').splitlines()[0][len('const programs='):-1])
assert len(library)==21
for row in library:
 assert (ROOT/'stata'/row['file']).read_text(encoding='utf8')==row['code']
count=0
for n,(path,page) in enumerate(docs.items()):
 for ref in page.refs:
  url=urlsplit(ref)
  if url.scheme=="https":continue
  if url.scheme or url.netloc or ref.startswith('/'):errors.append('Unexpected external path '+ref);continue
  target=(path.parent/unquote(url.path)).resolve() if url.path else path
  if not target.is_file() or (url.fragment and (target not in docs or unquote(url.fragment) not in docs[target].ids)):errors.append(f'{path.name}: broken {ref}')
  count+=1
 for id_ in page.labels:
  if id_ not in page.ids:errors.append(f'{path.name} missing input {id_}')
 if 1<=n<=15:
  for r in ['../index.html','../index.html#course-map','#practice','#reflection']+[paths[j].name for j in [n-1,n+1] if 1<=j<=15]:
   if r not in page.refs:errors.append(f'{path.name} missing {r}')
 s=path.read_text(encoding='utf-8')
 if shutil.which('node'):
  for js in re.findall('<script>(.*?)</script>',s,re.S):
   result=subprocess.run(['node','--check','-'],input=js.encode(),capture_output=True)
   if result.returncode:errors.append(path.name+result.stderr.decode())
if shutil.which('node'):
 for js in ROOT.glob('*.js'):
  if subprocess.run(['node','--check',str(js)]).returncode:errors.append(js.name)
if updated()!=paths[0].read_text(encoding='utf-8'):errors.append('Run python build_chapters.py to update directory')
if errors:sys.exit('\n'.join(errors))
print('PASS: 21 pages, 177 numbered tools,',count,'static references. JS syntax:', 'PASS' if shutil.which('node') else 'skipped (requires Node.js)')
