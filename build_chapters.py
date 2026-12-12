"""Rebuild the homepage tool directory from the published single-file chapters."""
from html import unescape
from pathlib import Path
import re,json
ROOT=Path(__file__).resolve().parent
def directory():
 result=[]
 for i in range(1,16):
  page=(ROOT/f'chapters/lecture-{i:02}.html').read_text(encoding='utf-8')
  titles=[[k,unescape(re.sub('<[^>]*>','',v)).strip()] for k,v in re.findall(r'<section id="([^"]+)"[^>]*>.*?<h2>(.*?)</h2>',page,re.S)]
  assert [k for k,v in titles if re.fullmatch('t[0-9]+',k)]==['t'+str(j) for j in range(1,10 if i==1 else 13)],i
  result.append(titles)
 return result
def updated():
 page=(ROOT/'index.html').read_text(encoding='utf-8')
 data=json.dumps(directory(),ensure_ascii=False).replace('<',r'\u003c')
 result,count=re.subn('^const directory = .*?;$',lambda m:'const directory = '+data+';',page,flags=re.M)
 assert count==1
 return result
if __name__=='__main__':
 (ROOT/'index.html').write_text(updated(),encoding='utf-8')
 print('已按15讲刷新全站工具目录。')
