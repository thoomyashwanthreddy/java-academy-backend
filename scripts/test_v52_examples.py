#!/usr/bin/env python3
"""Repeatable Java 21 runtime checks. No user code is executed, only checked-in reference fixtures."""
from pathlib import Path
import subprocess
root=Path(__file__).resolve().parents[1]/'content'
example=0;fixtures=0
for p in sorted((root/'v52-examples').glob('*/Main.java')):
 result=subprocess.run(['java',str(p)],capture_output=True,text=True,timeout=20,check=True)
 assert result.stdout.strip()==(p.parent/'expected.txt').read_text().strip(),p
 example+=1
for p in sorted((root/'v52-coding-fixtures').glob('*/Main.java')):
 for selector in ['0','1']:
  result=subprocess.run(['java',str(p)],capture_output=True,text=True,input=selector,timeout=20,check=True)
  assert result.stdout.strip()=='PASS',(p,selector,result.stdout)
  fixtures+=1
assert example==19 and fixtures==16
print(f'PASS {example} runnable lesson examples and {fixtures} coding fixture modes')
