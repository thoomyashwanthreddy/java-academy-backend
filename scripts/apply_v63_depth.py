"""Deterministic authoring step, never runs against production data."""
import json,csv,uuid,sys
from pathlib import Path
p=Path(__file__).resolve().parents[1]
src=p/'src/main/resources/academy/v6-content.json'
data=json.loads(src.read_text())
rows=list(csv.reader((p/'scripts/v63_depth.tsv').open(),delimiter='\t'))
assert len(rows)==30 and len({r[0] for r in rows})==30
q=lambda s:"'"+str(s).replace("'","''")+"'"
sql=['-- Additive lesson enrichments and knowledge checks. Existing IDs and learner records are preserved.']
for slug,scenario,tradeoff,exercise,prompt,a,b,c,d,correct,explain in rows:
    topic=data['CATALOG'][slug]
    block=f'\n\n## Production case study\n{scenario}\n\n## Engineering trade-offs\n{tradeoff}\n\n## Interview and design exercise\n{exercise}\n'
    if '## Production case study' not in topic['markdown']: topic['markdown']+=block
    else: assert topic['markdown'].endswith(block)
    topic['depthRevision']='v6.3 case study'
    # Do not claim technical review by an external reviewer.
    sql.append(f"UPDATE lessons SET content_markdown=content_markdown || {q(block)} WHERE slug={q(slug)} AND position('## Production case study' in content_markdown)=0;")
    id=uuid.uuid5(uuid.NAMESPACE_URL,'java-brew-v63:'+slug)
    sql.append(f"INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT {q(id)}::uuid,l.id,200,{','.join(map(q,[prompt,a,b,c,d]))},{int(correct)},{q(explain)} FROM lessons l WHERE l.slug={q(slug)} ON CONFLICT(id) DO NOTHING;")
offline=[{'id':r[0],'title':data['CATALOG'][r[0]]['title'],'body':data['CATALOG'][r[0]]['markdown']} for r in rows]
outputs={src:json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n',p/'src/main/resources/db/migration/V18__production_case_studies.sql':'\n'.join(sql)+'\n'}
front=p.parent/'java-academy-frontend'
if front.exists(): outputs[front/'public/academy-v6/offline-reading.json']=json.dumps(offline,ensure_ascii=False,separators=(',',':'))+'\n'
for path,content in outputs.items():
 if '--check' in sys.argv: assert path.read_text()==content,path
 else: path.write_text(content)
print('PASS 30 distinct production case studies and 30 additive questions')
