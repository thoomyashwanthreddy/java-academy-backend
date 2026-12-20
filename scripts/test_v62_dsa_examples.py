"""Compile and run trusted, authored V13 reference solutions, including hidden fixture inputs.
Never use this local script to run arbitrary learner submissions."""
from pathlib import Path
from tempfile import TemporaryDirectory
import re,subprocess
sql=(Path(__file__).resolve().parents[1]/'src/main/resources/db/migration/V13__v6_dsa_coding_exercises.sql').read_text()
def fields(s):
    out=[]; token=''; quote=False; depth=0; i=0
    while i<len(s):
        c=s[i]
        if c=="'":
            token+=c
            if quote and i+1<len(s) and s[i+1]=="'":token+="'";i+=2;continue
            quote=not quote
        elif not quote and c=='[':depth+=1;token+=c
        elif not quote and c==']':depth-=1;token+=c
        elif not quote and depth==0 and c==',':out.append(token.strip());token=''
        else:token+=c
        i+=1
    out.append(token.strip());return out
def literal(s):assert s.startswith("'") and s.endswith("'"),s[:100];return s[1:-1].replace("''","'")
problems={}
for match in re.finditer(r"INSERT INTO coding_problems\(([^)]+)\) VALUES\((.*?)\);$",sql,re.M|re.S):
    names=match.group(1).split(','); vals=fields(match.group(2));assert len(names)==len(vals),(names,len(vals))
    d=dict(zip(names,vals));problems[literal(d['id'])]=(literal(d['solution']),literal(d['harness']))
tests=[]
for match in re.finditer(r"INSERT INTO coding_tests\([^)]*\) VALUES\((.*?)\);$",sql,re.M):
    row=fields(match.group(1));tests.append((literal(row[0]),int(row[1]),literal(row[2]),literal(row[3])))
assert len(problems)==6 and len(tests)>=24,(len(problems),len(tests))
with TemporaryDirectory() as td:
    for k,(solution,harness) in problems.items():
        p=Path(td)/'Main.java';imports='\n'.join(line for line in solution.splitlines() if line.startswith('import '));body='\n'.join(line for line in solution.splitlines() if not line.startswith('import '));p.write_text(imports+'\n'+harness+'\n'+body+'\n')
        for id,n,stdin,expected in tests:
            if id!=k:continue
            run=subprocess.run(['java',str(p)],input=stdin,text=True,capture_output=True,timeout=15)
            assert run.returncode==0 and run.stdout.rstrip()==expected.rstrip(),(id,n,run.returncode,run.stdout,run.stderr,expected)
print(f'PASS {len(problems)} additional Java 21 DSA reference solutions and {len(tests)} visible/hidden fixture cases.')
