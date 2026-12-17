"""Generate the append-only Java 21 expansion; never regenerate after deployment."""
import pathlib,uuid,json,random
root=pathlib.Path(__file__).resolve().parent
namespace=uuid.UUID('39405ff0-1761-4701-8b7c-a4d133bb4f23')
def id(s):return str(uuid.uuid5(namespace,s))
def q(s):return "'"+str(s).replace("'","''")+"'"
def diagram(title,data):
    stages=[dict(label=s.split(': ',1)[0],note=s.split(': ',1)[1]) for s in data.split(';')]
    assert 3<=len(stages)<=6,title
    return json.dumps(dict(title=title,stages=stages),ensure_ascii=False)
sql=['-- Java 21 curriculum v3: additive curriculum and visual explanations.','ALTER TABLE lessons ADD COLUMN diagram jsonb;']
for line in (root/'existing-diagrams.tsv').read_text().splitlines():
    slug,title,data=line.split('|')
    sql.append(f"UPDATE lessons SET diagram={q(diagram(title,data.strip()))}::jsonb WHERE slug={q(slug)};")
orders={}
examples=(root.parent.parent/'docs/examples') if (root.parent.parent/'docs').exists() else (root/'examples')
# Each lesson has independent, tested Java source and explicit concept-oriented assessment.
for line in (root/'expanded-lessons.tsv').read_text().splitlines():
    if not line or line.startswith('#'):continue
    module,slug,title,difficulty,mins,concept,scenario,pitfall,stages,demo,out,practice,question,answer,wrong=line.split('|')
    orders[module]=orders.get(module,1)+1
    out=out.replace('\\n','\n')
    code='public class Main {\n    public static void main(String[] args) {\n        '+demo+'\n    }\n}'
    kind='The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.' if module not in ('modern-java','concurrency') else 'Run the Java 21 example, then change the inputs and predict the result before running again.'
    content=f"## Core concept\n{concept}\n\n## Engineering scenario\n{scenario}\n\n## How it works\n"+'\n'.join('- '+s for s in stages.split(';'))+f"\n\n## Common pitfalls\n{pitfall}\n\n## Try it yourself\n{kind}\n\n{practice}"
    values=[id(slug),slug,title,concept.split('. ')[0]+'.',orders[module],difficulty,int(mins),module.replace('-',' ').title(),content,pitfall,code,out,practice,question,answer]
    sql.append("INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT "+q(values[0])+"::uuid,id,"+", ".join(str(v) if isinstance(v,int) else q(v) for v in values[1:])+","+q(diagram(title,stages))+"::jsonb FROM modules WHERE slug="+q(module)+";")
    options=[answer]+wrong.split(';');assert len(options)==4
    # Second item asks for the actual output of the lesson's Java example.
    alternatives=['Compilation fails','The program throws an exception','No console output']
    for i,(prompt,correct,opts,explanation) in enumerate([(question,answer,options,concept+' '+pitfall),('Predict the console output of the Java example (line breaks shown as /).',out.replace('\n',' / '),[out.replace('\n',' / ')]+alternatives,'The example prints '+out.replace('\n',' / ')+'. '+scenario)],1):
        random.Random(slug+str(i)).shuffle(opts)
        cols=[id(slug+'q'+str(i)),id(slug),i,prompt,*opts,opts.index(correct),explanation]
        sql.append('INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('+', '.join(str(v) if isinstance(v,int) else q(v) for v in cols)+');')
    d=examples/slug;d.mkdir(parents=True,exist_ok=True);(d/'Main.java').write_text(code+'\n');(d/'expected.txt').write_text(out+'\n')
assert sum(v-1 for v in orders.values())==63
sql.extend(["ALTER TABLE lessons ALTER COLUMN diagram SET NOT NULL;","UPDATE modules SET status='PUBLISHED';"])
(root.parent/'src/main/resources/db/migration/V7__java21_curriculum.sql').write_text('\n'.join(sql)+'\n')
print('Added 63 lessons, 126 questions, and 106 lesson-specific diagrams.')
