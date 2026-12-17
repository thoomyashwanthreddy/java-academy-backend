"""Render curated text into deterministic, append-only Flyway SQL. Never regenerate an applied migration."""
import pathlib,uuid,random
root=pathlib.Path(__file__).resolve().parent
namespace=uuid.UUID('8294554e-0f7d-49ba-91fe-b9ff9838f43c')
def id(s):return str(uuid.uuid5(namespace,s))
def q(s):return "'"+str(s).replace("'","''")+"'"
def emit(name,cols,values):return f"INSERT INTO {name} ({cols}) VALUES ("+", ".join(q(x) if not isinstance(x,int) else str(x) for x in values)+");"
lines=(root/'priority-lessons.txt').read_text().splitlines()
rows=[]
for line in lines:
 if not line or line.startswith('#'):continue
 if '|' in line and not line.startswith('Q '):
  module,slug,title,difficulty,mins=line.split('|')
  row=dict(module=module,slug=slug,title=title,difficulty=difficulty,mins=int(mins),questions=[])
  rows.append(row)
 elif line.startswith('Q '):row['questions'].append(line[2:].split('|'))
 else:
  key,val=line.split(' ',1);row[key.lower()]=val.replace('\\n','\n')
sql=['-- Generated from content/priority-lessons.txt. Preserve this migration after deployment.']
orders={}
for r in rows:
 module,slug=r['module'],r['slug']; lid=id(slug)
 orders[module]=orders.get(module,1)+1
 required=['concept','case','pitfall','deep','snippet','demo','output','practice','interview','answer']
 assert all(x in r for x in required) and len(r['questions'])==8,slug
 markdown='## Core concept\n'+r['concept']+'\n\n## Engineering scenario\n'+r['case']+'\n\n## Framework / protocol example\n```text\n'+r['snippet']+'\n```\n\n## Common mistakes\n'+r['pitfall']+'\n\n## Runnable analogy\nThe Java-only example below demonstrates a related idea without requiring framework dependencies. The framework example above belongs inside a configured project.'
 code='public class Main {\n    public static void main(String[] args) {\n        '+r['demo']+'\n    }\n}'
 values=[lid,r['slug'],r['title'],r['concept'].split('. ')[0]+'.',orders[module],r['difficulty'],r['mins'],module.replace('-',' ').title(),markdown,r['deep'],code,r['output'],r['practice'],r['interview'],r['answer']]
 sql.append("INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer) SELECT "+q(values[0])+"::uuid,id,"+", ".join(str(v) if isinstance(v,int) else q(v) for v in values[1:])+" FROM modules WHERE slug="+q(module)+";")
 for i, (prompt,correct,*wrong) in enumerate(r['questions'],1):
  assert len(wrong)==3
  options=[correct]+wrong;random.Random(slug+str(i)).shuffle(options)
  sql.append(emit('questions','id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation',[id(slug+str(i)),lid,i,prompt,*options,options.index(correct),correct+'. '+(r['concept'] if i==1 else r['deep'] if i==8 else 'Review the lesson explanation and compare this choice with the other options.')]))
 dest=(root.parent.parent/'docs'/'examples' if (root.parent.parent/'docs').exists() else root/'examples')/slug;dest.mkdir(parents=True,exist_ok=True)
 (dest/'Main.java').write_text(code+'\n');(dest/'expected.txt').write_text(r['output']+'\n')
# Source data lives alongside this generator. Do not update old migrations.
target=root.parent/'src/main/resources/db/migration/V4__priority_curriculum.sql'
target.write_text('\n'.join(sql)+'\n')
print(f'{len(rows)} lessons, {sum(len(r["questions"]) for r in rows)} questions')
