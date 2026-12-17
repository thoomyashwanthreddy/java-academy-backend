#!/usr/bin/env python3
"""Static migration consistency check; not a PostgreSQL parser or live migration test."""
import re,json,collections,pathlib
base=pathlib.Path(__file__).resolve().parents[1]
d=base/'src/main/resources/db/migration'
v11=(d/'V11__v52_curriculum_practice.sql').read_text()
prior='\n'.join(p.read_text() for p in d.glob('V*.sql') if p.name!='V11__v52_curriculum_practice.sql')
# Extract stable lesson IDs and slugs from V4 and new inserts (quoted SQL literals).
lesson_re=r"\('([0-9a-f-]{36})',\s*'([0-9a-f-]{36})',\s*'([^']+)'"
rows=re.findall(lesson_re,prior)
old={slug for _,mod,slug in rows if mod.startswith('10000000-')}
old.update(re.findall(r"INSERT INTO lessons\([^\n]+\) SELECT '[0-9a-f-]{36}'::uuid,id,'([^']+)'",prior))
assert len(old)==111, (len(old),sorted(old))
new=set(re.findall(r"INSERT INTO lessons\([^\n]+\) SELECT '[^']+'::uuid,m.id,'([^']+)'",v11))
assert len(new)==87 and not old&new, len(new)
# Existence of all metadata, edition membership, and challenge links
meta=set(re.findall(r"INSERT INTO lesson_catalog_metadata SELECT [^\n]+?WHERE l.slug='([^']+)'",v11))
assert meta==old|new, (len(meta),(old|new)-meta,meta-(old|new))
module_slugs=set(re.findall(r"\('10000000-[^']+',\s*'([^']+)'",prior))
assert len(module_slugs)==13
new_mods=set(re.findall(r"FROM modules m WHERE m.slug='([^']+)' ON CONFLICT\(slug\)",v11))
assert new_mods<=module_slugs, (module_slugs,new_mods)
rows=[]
for line in v11.splitlines():
 if not line.startswith('INSERT INTO practice_catalog('): continue
 # Pull the first fields and the last lesson slug; strings may contain SQL escapes and unicode.
 first=re.search(r"SELECT '([^']+)',l.id,(NULL|'[^']+'),(\d+),'([^']+)','([^']+)'",line)
 topic=re.search(r"FROM lessons l WHERE l.slug='([^']+)';$",line)
 assert first and topic, line[:300]
 rows.append((*first.groups(),topic.group(1)))
assert len(rows)==1017
assert len({r[0] for r in rows})==len(rows)
assert {r[-1] for r in rows}==meta
counts=collections.defaultdict(set)
for _,_,_,level,_,topic in rows:counts[topic].add(level)
assert all(l=={'Beginner','Intermediate','Advanced'} for l in counts.values())
coding={r[1][1:-1] for r in rows if r[1]!='NULL'}
old_code=set(re.findall(r"INSERT INTO coding_problems VALUES\('([^']+)'",prior))
new_code=set(re.findall(r"INSERT INTO coding_problems VALUES\('([^']+)'",v11))
assert len(old_code)==16 and len(new_code)==8 and old_code|new_code==coding
assert set(re.findall(r"INSERT INTO coding_tests VALUES\('([^']+)'",v11))==new_code
# Test catalog insertion references declared SQL objects; no destructive migration.
assert not re.search(r"^(DROP TABLE|TRUNCATE TABLE|DELETE FROM)\b",v11,re.I|re.M)
print(f"PASS {len(module_slugs)} modules; {len(old)} retained + {len(new)} added = {len(meta)} topics; {len(rows)} practice rows; 3 levels per topic")
print(f"PASS {len(coding)} runner-backed problems, {len(rows)-len(coding)} guided; {dict(collections.Counter(r[3] for r in rows))}")
print("Compatible bank totals:",{v:sum(int(r[2])<=v for r in rows) for v in [8,11,17,21,25,27]})
