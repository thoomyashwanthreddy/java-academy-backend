"""Author-only deterministic Java 21 challenge generator; never run learner code locally."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json,sys,subprocess
base=Path(__file__).resolve().parents[1]
rows=[]
def add(key,title,level,topic,task,signature,default,sol,harness,format,hint,complexity,cases):
    rows.append(dict(key=key,title=title,level=level,topic='lesson/21/'+topic,task=task,signature=signature,default=default,sol=sol,harness=harness,format=format,hint=hint,complexity=complexity,cases=cases))
arr='int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();'
strarr='int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();'

add('longest-error-run','Longest consecutive error streak','Beginner','http-method-semantics','Given HTTP status observations, return the longest consecutive run of codes 500 through 599 inclusive. Empty input returns zero.','static int longest(int[] a)','0','int best=0,current=0;for(int x:a){current=x>=500&&x<600?current+1:0;best=Math.max(best,current);}return best;',arr+'System.out.println(Solution.longest(a));','n then n status codes','Reset the counter on any non-5xx response.','O(n) time, O(1) space.',[('7 500 503 200 502 503 504 200','3'),('0','0'),('5 499 500 599 600 500','2'),('3 200 429 400','0')])
add('distinct-tenants','Count duplicate tenant IDs','Beginner','hashset-treeset','Count the number of distinct tenant IDs that occur at least twice. Case sensitive.','static int repeated(String[] a)','0','Set<String> seen=new HashSet<>(),dup=new HashSet<>();for(String x:a)if(!seen.add(x))dup.add(x);return dup.size();',strarr+'System.out.println(Solution.repeated(a));','n then n IDs','Keep two sets: encountered and repeated.','Expected O(n) time and space.',[('6 a b b a a c','2'),('0','0'),('5 A a A a A','2'),('3 a b c','0')])
add('request-budget-window','Longest affordable request window','Intermediate','complexity','Given nonnegative integer costs and a nonnegative long budget, return maximum length of a contiguous window whose total does not exceed budget.','static int window(int[] a,long budget)','0','long sum=0;int left=0,best=0;for(int right=0;right<a.length;right++){sum+=a[right];while(sum>budget)sum-=a[left++];best=Math.max(best,right-left+1);}return best;',arr+'System.out.println(Solution.window(a,s.nextLong()));','n then n costs then budget','Nonnegative costs make the sliding-window invariant valid.','O(n) time, O(1) space.',[('5 3 1 2 4 1 6','3'),('0 0','0'),('4 0 0 3 0 0','2'),('3 2147483647 2147483647 1 4294967294','2')])
add('p99-nearest-rank','Nearest-rank p99 latency','Intermediate','capacity-estimation','Given nonnegative integer latencies, return nearest-rank p99 (ceil(0.99*n), 1-based), or -1 for empty input.','static int p99(int[] a)','-1','if(a.length==0)return -1;int[] b=a.clone();Arrays.sort(b);int rank=(int)((99L*b.length+99)/100);return b[rank-1];',arr+'System.out.println(Solution.p99(a));','n then n latencies','Sort a copy, avoid integer overflow in rank.','O(n log n) time, O(n) space.',[('4 20 9 30 1','30'),('0','-1'),('3 0 0 0','0'),('1 2147483647','2147483647')])
add('dependency-order','Detect a dependency cycle','Advanced','dependency-conflicts','Given n services numbered 0 to n-1 and directed dependency edges u->v, return true if graph contains a cycle; duplicate edges are allowed.','static boolean cyclic(int n,int[][] edges)','false','List<List<Integer>> adj=new ArrayList<>();for(int i=0;i<n;i++)adj.add(new ArrayList<>());int[] deg=new int[n];for(int[] e:edges){adj.get(e[0]).add(e[1]);deg[e[1]]++;}Queue<Integer> q=new ArrayDeque<>();for(int i=0;i<n;i++)if(deg[i]==0)q.add(i);int done=0;while(!q.isEmpty()){int u=q.remove();done++;for(int v:adj.get(u))if(--deg[v]==0)q.add(v);}return done!=n;','int n=s.nextInt(),m=s.nextInt();int[][] e=new int[m][2];for(int i=0;i<m;i++){e[i][0]=s.nextInt();e[i][1]=s.nextInt();}System.out.println(Solution.cyclic(n,e));','n m followed by m edge pairs','Remove vertices with zero indegree; unfinished vertices imply a cycle.','O(n+m) time and space.',[('3 3 0 1 1 2 2 0','true'),('3 2 0 1 0 2','false'),('1 1 0 0','true'),('0 0','false')])
add('merge-maintenance','Merge overlapping maintenance intervals','Advanced','complexity','Count merged intervals for closed integer windows [start,end] where start<=end. Intervals sharing an endpoint overlap; adjacent but disjoint intervals do not.','static int merged(int[][] a)','0','if(a.length==0)return 0;Arrays.sort(a,Comparator.comparingInt(x->x[0]));int count=1,end=a[0][1];for(int i=1;i<a.length;i++){if(a[i][0]>end){count++;end=a[i][1];}else end=Math.max(end,a[i][1]);}return count;','int n=s.nextInt();int[][] a=new int[n][2];for(int i=0;i<n;i++){a[i][0]=s.nextInt();a[i][1]=s.nextInt();}System.out.println(Solution.merged(a));','n then n start end pairs','Sort by start; extend the end of the current merged group.','O(n log n) time, O(n) sort space.',[('4 5 8 1 3 3 5 10 12','2'),('0','0'),('3 1 1 2 2 2 3','2'),('3 -2147483648 -2147483648 0 1 2147483647 2147483647','3')])
def q(x):return "'"+str(x).replace("'","''")+"'"
def code(d,body):return "import java.util.*;\nclass Solution {\n "+d['signature']+"{"+body+"}\n}"
def harness(d):return 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);'+d['harness']+'} }'
sql=['-- Original engineering-oriented coding challenges: additive, no prior IDs changed.']
path=base/'src/main/resources/academy/v6-content.json'
data=json.loads(path.read_text())
for d in rows:
    k='v71-'+d['key'];starter=code(d,'return '+d['default']+';')
    solution=code(d,d['sol'])
    fields=[q(k),'21',q(d['level']),q(d['title']),q(d['topic']),q(d['task']),q('Original production engineering practice'),q(json.dumps(d['cases'][:2])),q(d['signature']),q(starter),'ARRAY['+q(d['hint'])+']',q(solution),q(d['hint']),q(d['complexity']),q(harness(d)),q(d['format'])]
    sql.append('INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('+','.join(fields)+');')
    for i,(stdin,out) in enumerate(d['cases'],1):sql.append(f"INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES({q(k)},{i},{q(stdin)},{q(out)},{'TRUE' if i<=2 else 'FALSE'});")
    v={'title':d['title'],'level':d['level'],'topic':d['topic'],'task':d['task'],'starter':starter,'examples':d['cases'][:2],'hint':d['hint'],'signature':d['signature'],'inputFormat':d['format'],'codingId':k}
    if '--check' in sys.argv:assert data['NEW_CHALLENGES'][d['key']]==json.loads(json.dumps(v)),k
    else:data['NEW_CHALLENGES'][d['key']]=v
migration=base/'src/main/resources/db/migration/V24__v71_coding_bank.sql'
encoded='\n'.join(sql)+'\n'
if '--check' in sys.argv:assert migration.read_text()==encoded
else:
    migration.write_text(encoded);path.write_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n')

if '--test' in sys.argv:
    from concurrent.futures import ThreadPoolExecutor
    def verify(d):
        with TemporaryDirectory() as td:
            p=Path(td)/'Main.java';p.write_text('import java.util.*;\n'+harness(d)+'\n'+code(d,d['sol']).split('\n',1)[1])
            for i,(stdin,expected) in enumerate(d['cases'],1):
                done=subprocess.run(['java',str(p)],input=stdin,text=True,capture_output=True,timeout=20)
                assert done.returncode==0 and done.stdout.strip()==expected,(d['key'],i,done.stdout,done.stderr,expected)
        return len(d['cases'])
    with ThreadPoolExecutor(max_workers=3) as pool: n=sum(pool.map(verify,rows))
    print(f'PASS {len(rows)} independently authored solutions, {n} visible and hidden tests')
