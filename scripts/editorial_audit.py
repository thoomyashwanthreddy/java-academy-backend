"""Offline inventory, no network or private data. Findings are candidates, never publication decisions."""
from pathlib import Path
import json,datetime,sys
base=Path(__file__).resolve().parents[1]
data=json.loads((base/'src/main/resources/academy/v6-content.json').read_text())
today=datetime.date.today()
findings=[]
for slug,topic in data['CATALOG'].items():
    issues=[]
    reviewed=topic.get('reviewedAt')
    try:
        if (today-datetime.date.fromisoformat(reviewed)).days>180:issues.append('Recorded review older than 180 days')
    except (ValueError,TypeError):issues.append('No recorded review date')
    if not topic.get('sourceUrl'):issues.append('Add or verify a primary reference')
    if not topic.get('depthRevision'):issues.append('Candidate for production case study')
    if not topic.get('code'):issues.append('Consider a tested code example or framework lab')
    if issues:findings.append({'topic':slug,'title':topic['title'],'issues':issues})
result={'generatedDate':str(today),'topicCount':len(data['CATALOG']),'candidateCount':len(findings),'note':'Inventory only; source accuracy, link status and runtime compatibility not verified.', 'findings':findings}
if '--json' in sys.argv:print(json.dumps(result,ensure_ascii=False,indent=2))
else:print(f"{result['candidateCount']} of {result['topicCount']} topics have review candidates. No files changed.")
