"""Build the deliberately public, released-track snapshot from authored v6 content.
No DB connections, user records, grader harnesses, or hidden tests are used.
Run from combined release or backend repo; --check verifies committed artifacts.
"""
import json, sys
from pathlib import Path
backend=Path(__file__).resolve().parents[1]
source=backend/'src/main/resources/academy/v6-content.json'
data=json.loads(source.read_text())
top_keys=['MODULES','CATALOG','BANK','FOUNDATION_UNITS','FOUNDATION_SCENES','DSA_UNITS','DSA_STAGE_NOTES','PATHS','STUDIOS','LLD','PROJECTS','REFERENCES','DEEP','LANGUAGE_PREVIEWS','NEW_CHALLENGES']
out={k:data[k] for k in top_keys}
cat_fields='title summary difficulty group markdown pitfall code output practice question answer source diagram module min priority reviewedAt featureStatus jep sourceUrl releaseSource visualScene visualStages labLabel depthRevision'.split()
bank_fields='id title module topic difficulty min type desc context signature starter solution examples hints explain topicId status grading sourceType criteria priority'.split()
new_fields='title level topic task starter examples hint signature inputFormat codingId'.split()
out['CATALOG']={k:{f:v[f] for f in cat_fields if f in v} for k,v in data['CATALOG'].items() if v['min']<=27}
out['MODULES']=[{**m,'topics':[t for t in m['topics'] if t['id'] in out['CATALOG']]} for m in data['MODULES']]
out['BANK']=[{f:b[f] for f in bank_fields if f in b} for b in data['BANK'] if b['min']<=27 and b['topicId'] in out['CATALOG']]
out['NEW_CHALLENGES']={k:{f:v[f] for f in new_fields if f in v} for k,v in data['NEW_CHALLENGES'].items()}
def verify(obj):
    if isinstance(obj,dict):
        for k,v in obj.items():
            assert k.lower() not in {'harness','tests','hidden','hiddentests','hidden_tests','testcases','password','token','email','userid','user_id','secret','apikey'}, k
            verify(v)
    elif isinstance(obj,list):
        for x in obj:verify(x)
verify(out)
assert len(out['MODULES'])==13 and len(out['CATALOG'])==198 and len(out['BANK'])==1017
assert sum(b['grading']=='runner-required' for b in out['BANK'])==24
out['release']={'version':'7.0.1','releasedEditions':[8,11,17,21,25,27],'outlookEditions':[],'retainedPracticeEntries':len(data['BANK']),'retainedEditionTopics':len(data['CATALOG'])}
encoded=json.dumps(out,ensure_ascii=False,separators=(',',':'))+'\n'
paths=[backend/'src/main/resources/academy/public-v61.json']
frontend=backend.parent/'java-academy-frontend'
if frontend.exists(): paths.append(frontend/'public/academy-v6/guest.json')
for p in paths:
    if '--check' in sys.argv: assert p.read_text()==encoded, f'Outdated public content: {p}'
    else: p.write_text(encoded)
print(f"PASS public snapshot: 198 edition topics, 1017 practice entries (993 guided, 24 runner-linked), {len(out['NEW_CHALLENGES'])} additional challenges.")
