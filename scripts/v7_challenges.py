"""Author-only deterministic Java 21 challenge generator; never run learner code locally."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json,sys,subprocess
base=Path(__file__).resolve().parents[1]
rows=[
 dict(key='idempotent-total',title='Idempotent invoice total',level='Beginner',topic='lesson/21/rest-idempotency',task='Given invoice ID/amount pairs, sum the amount of each ID only on its first occurrence. IDs are case-sensitive; n may be zero. Amounts are signed int values; return long.',
 signature='static long total(String[] ids,int[] amounts)',default='0L',sol='Set<String> seen=new HashSet<>();long sum=0;for(int i=0;i<ids.length;i++)if(seen.add(ids[i]))sum+=amounts[i];return sum;',harness='int n=s.nextInt();String[] ids=new String[n];int[] amounts=new int[n];for(int i=0;i<n;i++){ids[i]=s.next();amounts[i]=s.nextInt();}System.out.println(Solution.total(ids,amounts));',
 format='n followed by n ID amount pairs',hint='Track first-seen IDs in a HashSet; accumulate only on successful add.',complexity='Expected O(n) time and O(n) space under standard hash distribution assumptions.',cases=[('4 A 10 B 20 A 99 C -5','25'),('0','0'),('3 a 2147483647 A 2147483647 a 0','4294967294'),('2 x -1 x 50','-1')]),
 dict(key='retry-budget',title='Bounded retry delay budget',level='Beginner',topic='lesson/21/retry-dlq',task='Return the sum of delays before each retry (initial call has no delay). There are r retries, initial delay d and cap c, each nonnegative. Each delay doubles until capped. Inputs 0≤r≤1000 and 0≤d,c≤1,000,000,000.',
 signature='static long delay(int r,long d,long c)',default='0L',sol='long total=0,next=Math.min(d,c);for(int i=0;i<r;i++){total+=next;next=Math.min(c,next*2);}return total;',harness='System.out.println(Solution.delay(s.nextInt(),s.nextLong(),s.nextLong()));',format='r d c',hint='Cap each delay, then add it to a long total.',complexity='O(r) time and O(1) space.',cases=[('4 100 250','800'),('0 100 250','0'),('3 0 50','0'),('1000 1000000000 1000000000','1000000000000')]),
 dict(key='pending-orders',title='Reconcile pending orders',level='Intermediate',topic='lesson/21/collections',task='Return IDs appearing in submitted orders but not in completed orders. Preserve the first submitted order and emit each ID at most once. Both input lists may be empty.',
 signature='static List<String> pending(String[] submitted,String[] completed)',default='List.of()',sol='Set<String> done=new HashSet<>(Arrays.asList(completed));Set<String> emitted=new LinkedHashSet<>();for(String id:submitted)if(!done.contains(id))emitted.add(id);return new ArrayList<>(emitted);',harness='int n=s.nextInt(),m=s.nextInt();String[] a=new String[n],b=new String[m];for(int i=0;i<n;i++)a[i]=s.next();for(int i=0;i<m;i++)b[i]=s.next();System.out.println(Solution.pending(a,b));',format='n m followed by n submitted IDs then m completed IDs',hint='Use a completed set plus an insertion-order set for pending IDs.',complexity='Expected O(n+m) time and O(n+m) space.',cases=[('5 2 A B C A D C X','[A, B, D]'),('0 0','[]'),('4 2 a A a b a b','[A]'),('2 2 E F E F','[]')]),
 dict(key='latency-percentile',title='Calculate nearest-rank p95 latency',level='Intermediate',topic='lesson/21/metrics-slos',task='Given n integer durations in milliseconds (n>=1), return nearest-rank p95: the value at 1-based rank ceil(0.95*n) after sorting. Do not mutate the caller array.',signature='static int p95(int[] latency)',default='0',sol='int[] sorted=latency.clone();Arrays.sort(sorted);int rank=(int)((95L*sorted.length+99)/100);return sorted[rank-1];',harness='int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();int[] original=a.clone();int v=Solution.p95(a);System.out.println(Arrays.equals(a,original)?String.valueOf(v):"MUTATED");',format='n followed by n durations',hint='Use integer ceil arithmetic and sort a copy.',complexity='O(n log n) time, O(n) additional space for a clone.',cases=[('5 4 1 7 2 3','7'),('1 42','42'),('20 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1','19'),('3 8 8 8','8')]),
 dict(key='rate-window',title='Count events inside a sliding time window',level='Advanced',topic='lesson/21/rate-limiting',task='Given nondecreasing integer timestamps and positive window width w, return maximum number of events in any interval [t,t+w). Repeated timestamps count individually; n may be zero.',signature='static int maxEvents(int[] timestamps,int w)',default='0',sol='int left=0,best=0;for(int right=0;right<timestamps.length;right++){while((long)timestamps[right]-timestamps[left]>=w)left++;best=Math.max(best,right-left+1);}return best;',harness='int n=s.nextInt(),w=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.maxEvents(a,w));',format='n w followed by n sorted timestamps',hint='Keep the first timestamp that is strictly less than w away from right.',complexity='O(n) time and O(1) auxiliary space.',cases=[('6 3 1 2 3 4 4 7','4'),('0 2','0'),('4 1 7 7 8 8','2'),('2 2147483647 -2147483648 2147483647','1')]),
 dict(key='dependency-safety',title='Validate task dependencies',level='Advanced',topic='lesson/21/dependency-conflicts',task='Given n tasks (0..n-1) and directed prerequisite edges u->v, return true if all tasks can be completed (the graph is acyclic); otherwise false. Parallel edges and self-loops are valid inputs.',signature='static boolean acyclic(int n,int[][] edges)',default='false',sol='List<List<Integer>> g=new ArrayList<>();for(int i=0;i<n;i++)g.add(new ArrayList<>());int[] in=new int[n];for(int[] e:edges){g.get(e[0]).add(e[1]);in[e[1]]++;}Deque<Integer> q=new ArrayDeque<>();for(int i=0;i<n;i++)if(in[i]==0)q.add(i);int count=0;while(!q.isEmpty()){int u=q.remove();count++;for(int v:g.get(u))if(--in[v]==0)q.add(v);}return count==n;',harness='int n=s.nextInt(),m=s.nextInt();int[][] e=new int[m][2];for(int i=0;i<m;i++){e[i][0]=s.nextInt();e[i][1]=s.nextInt();}System.out.println(Solution.acyclic(n,e));',format='n m followed by m prerequisite pairs',hint='Use Kahn’s topological sort with an indegree counter.',complexity='O(n+m) time and O(n+m) space.',cases=[('4 3 0 1 0 2 2 3','true'),('2 2 0 1 1 0','false'),('1 1 0 0','false'),('3 2 0 1 0 1','true')])
]
def q(x):return "'"+str(x).replace("'","''")+"'"
def code(d,body):return "import java.util.*;\nclass Solution {\n "+d['signature']+"{"+body+"}\n}"
def harness(d):return 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);'+d['harness']+'} }'
sql=['-- Original engineering-oriented coding challenges: additive, no prior IDs changed.']
path=base/'src/main/resources/academy/v6-content.json'
data=json.loads(path.read_text())
for d in rows:
    k='v7-'+d['key'];starter=code(d,'return '+d['default']+';')
    solution=code(d,d['sol'])
    fields=[q(k),'21',q(d['level']),q(d['title']),q(d['topic']),q(d['task']),q('Original production engineering practice'),q(json.dumps(d['cases'][:2])),q(d['signature']),q(starter),'ARRAY['+q(d['hint'])+']',q(solution),q(d['hint']),q(d['complexity']),q(harness(d)),q(d['format'])]
    sql.append('INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('+','.join(fields)+');')
    for i,(stdin,out) in enumerate(d['cases'],1):sql.append(f"INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES({q(k)},{i},{q(stdin)},{q(out)},{'TRUE' if i<=2 else 'FALSE'});")
    v={'title':d['title'],'level':d['level'],'topic':d['topic'],'task':d['task'],'starter':starter,'examples':d['cases'][:2],'hint':d['hint'],'signature':d['signature'],'inputFormat':d['format'],'codingId':k}
    if '--check' in sys.argv:assert data['NEW_CHALLENGES'][d['key']]==json.loads(json.dumps(v)),k
    else:data['NEW_CHALLENGES'][d['key']]=v
migration=base/'src/main/resources/db/migration/V20__v7_coding_challenges.sql'
encoded='\n'.join(sql)+'\n'
if '--check' in sys.argv:assert migration.read_text()==encoded
else:
    migration.write_text(encoded);path.write_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n')
# Verify using the JDK source launcher with authored solutions only.
if '--test' in sys.argv:
    with TemporaryDirectory() as td:
        for d in rows:
            p=Path(td)/'Main.java';p.write_text('import java.util.*;\n'+harness(d)+'\n'+code(d,d['sol']).split('\n',1)[1])
            for n,(stdin,expected) in enumerate(d['cases'],1):
                run=subprocess.run(['java',str(p)],input=stdin,text=True,capture_output=True,timeout=10)
                assert run.returncode==0 and run.stdout.strip()==expected,(d['key'],n,run.stdout,run.stderr,expected)
    print('PASS 6 new Java solutions compiled and 24 authored visible/hidden cases executed')
