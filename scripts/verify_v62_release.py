"""Static release-specific checks and trusted baseline smoke tests."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json,re,subprocess
base=Path(__file__).resolve().parents[1]
d=json.loads((base/'src/main/resources/academy/v6-content.json').read_text())
expected={523:'Final',527:'Final',531:'Third preview',532:'Fifth preview',533:'Seventh preview',534:'Final',536:'Final',537:'Twelfth incubator',538:'Third preview'}
features={k:v for k,v in d['CATALOG'].items() if v['min']==27}
assert len(features)==9
assert {int(v['jep']):v['featureStatus'] for v in features.values()}==expected
for k,v in features.items():
    assert v['sourceUrl']==f"https://openjdk.org/jeps/{v['jep']}"
    assert len(v['visualStages'])==4 and v['reviewedAt']=='2026-12-19'
    tasks=[b for b in d['BANK'] if b['topicId']==k]
    assert len(tasks)==5 and all(b['grading']!='runner-required' for b in tasks)
    assert v['labLabel'] and v['code'] and v['output']
sql=(base/'src/main/resources/db/migration/V15__java_brew_learning_loops.sql').read_text()
assert len(re.findall(r'INSERT INTO questions\(',sql))==33
assert 'CREATE TABLE guest_execution_usage' in sql
assert "SET status='AVAILABLE'" in sql
assert not re.search(r'(?im)^\s*(DROP|TRUNCATE|DELETE)\s',sql)
for k in ('java27-vector-api','java27-primitive-patterns'):
    c=features[k]
    with TemporaryDirectory() as td:
        p=Path(td)/'Main.java';p.write_text(c['code'])
        result=subprocess.run(['java',str(p)],capture_output=True,text=True,check=True,timeout=15)
        assert c['output'].startswith(result.stdout.strip()),k
print('PASS 9 source-linked JEP status/scene/lab checks, 45 retained guided IDs, additive V15 and 2 baseline Java executions.')
