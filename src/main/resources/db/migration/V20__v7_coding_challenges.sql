-- Original engineering-oriented coding challenges: additive, no prior IDs changed.
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-idempotent-total',21,'Beginner','Idempotent invoice total','lesson/21/rest-idempotency','Given invoice ID/amount pairs, sum the amount of each ID only on its first occurrence. IDs are case-sensitive; n may be zero. Amounts are signed int values; return long.','Original production engineering practice','[["4 A 10 B 20 A 99 C -5", "25"], ["0", "0"]]','static long total(String[] ids,int[] amounts)','import java.util.*;
class Solution {
 static long total(String[] ids,int[] amounts){return 0L;}
}',ARRAY['Track first-seen IDs in a HashSet; accumulate only on successful add.'],'import java.util.*;
class Solution {
 static long total(String[] ids,int[] amounts){Set<String> seen=new HashSet<>();long sum=0;for(int i=0;i<ids.length;i++)if(seen.add(ids[i]))sum+=amounts[i];return sum;}
}','Track first-seen IDs in a HashSet; accumulate only on successful add.','Expected O(n) time and O(n) space under standard hash distribution assumptions.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] ids=new String[n];int[] amounts=new int[n];for(int i=0;i<n;i++){ids[i]=s.next();amounts[i]=s.nextInt();}System.out.println(Solution.total(ids,amounts));} }','n followed by n ID amount pairs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-idempotent-total',1,'4 A 10 B 20 A 99 C -5','25',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-idempotent-total',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-idempotent-total',3,'3 a 2147483647 A 2147483647 a 0','4294967294',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-idempotent-total',4,'2 x -1 x 50','-1',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-retry-budget',21,'Beginner','Bounded retry delay budget','lesson/21/retry-dlq','Return the sum of delays before each retry (initial call has no delay). There are r retries, initial delay d and cap c, each nonnegative. Each delay doubles until capped. Inputs 0≤r≤1000 and 0≤d,c≤1,000,000,000.','Original production engineering practice','[["4 100 250", "800"], ["0 100 250", "0"]]','static long delay(int r,long d,long c)','import java.util.*;
class Solution {
 static long delay(int r,long d,long c){return 0L;}
}',ARRAY['Cap each delay, then add it to a long total.'],'import java.util.*;
class Solution {
 static long delay(int r,long d,long c){long total=0,next=Math.min(d,c);for(int i=0;i<r;i++){total+=next;next=Math.min(c,next*2);}return total;}
}','Cap each delay, then add it to a long total.','O(r) time and O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);System.out.println(Solution.delay(s.nextInt(),s.nextLong(),s.nextLong()));} }','r d c');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-retry-budget',1,'4 100 250','800',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-retry-budget',2,'0 100 250','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-retry-budget',3,'3 0 50','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-retry-budget',4,'1000 1000000000 1000000000','1000000000000',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-pending-orders',21,'Intermediate','Reconcile pending orders','lesson/21/collections','Return IDs appearing in submitted orders but not in completed orders. Preserve the first submitted order and emit each ID at most once. Both input lists may be empty.','Original production engineering practice','[["5 2 A B C A D C X", "[A, B, D]"], ["0 0", "[]"]]','static List<String> pending(String[] submitted,String[] completed)','import java.util.*;
class Solution {
 static List<String> pending(String[] submitted,String[] completed){return List.of();}
}',ARRAY['Use a completed set plus an insertion-order set for pending IDs.'],'import java.util.*;
class Solution {
 static List<String> pending(String[] submitted,String[] completed){Set<String> done=new HashSet<>(Arrays.asList(completed));Set<String> emitted=new LinkedHashSet<>();for(String id:submitted)if(!done.contains(id))emitted.add(id);return new ArrayList<>(emitted);}
}','Use a completed set plus an insertion-order set for pending IDs.','Expected O(n+m) time and O(n+m) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt();String[] a=new String[n],b=new String[m];for(int i=0;i<n;i++)a[i]=s.next();for(int i=0;i<m;i++)b[i]=s.next();System.out.println(Solution.pending(a,b));} }','n m followed by n submitted IDs then m completed IDs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-pending-orders',1,'5 2 A B C A D C X','[A, B, D]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-pending-orders',2,'0 0','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-pending-orders',3,'4 2 a A a b a b','[A]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-pending-orders',4,'2 2 E F E F','[]',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-latency-percentile',21,'Intermediate','Calculate nearest-rank p95 latency','lesson/21/metrics-slos','Given n integer durations in milliseconds (n>=1), return nearest-rank p95: the value at 1-based rank ceil(0.95*n) after sorting. Do not mutate the caller array.','Original production engineering practice','[["5 4 1 7 2 3", "7"], ["1 42", "42"]]','static int p95(int[] latency)','import java.util.*;
class Solution {
 static int p95(int[] latency){return 0;}
}',ARRAY['Use integer ceil arithmetic and sort a copy.'],'import java.util.*;
class Solution {
 static int p95(int[] latency){int[] sorted=latency.clone();Arrays.sort(sorted);int rank=(int)((95L*sorted.length+99)/100);return sorted[rank-1];}
}','Use integer ceil arithmetic and sort a copy.','O(n log n) time, O(n) additional space for a clone.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();int[] original=a.clone();int v=Solution.p95(a);System.out.println(Arrays.equals(a,original)?String.valueOf(v):"MUTATED");} }','n followed by n durations');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-latency-percentile',1,'5 4 1 7 2 3','7',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-latency-percentile',2,'1 42','42',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-latency-percentile',3,'20 20 19 18 17 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1','19',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-latency-percentile',4,'3 8 8 8','8',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-rate-window',21,'Advanced','Count events inside a sliding time window','lesson/21/rate-limiting','Given nondecreasing integer timestamps and positive window width w, return maximum number of events in any interval [t,t+w). Repeated timestamps count individually; n may be zero.','Original production engineering practice','[["6 3 1 2 3 4 4 7", "4"], ["0 2", "0"]]','static int maxEvents(int[] timestamps,int w)','import java.util.*;
class Solution {
 static int maxEvents(int[] timestamps,int w){return 0;}
}',ARRAY['Keep the first timestamp that is strictly less than w away from right.'],'import java.util.*;
class Solution {
 static int maxEvents(int[] timestamps,int w){int left=0,best=0;for(int right=0;right<timestamps.length;right++){while((long)timestamps[right]-timestamps[left]>=w)left++;best=Math.max(best,right-left+1);}return best;}
}','Keep the first timestamp that is strictly less than w away from right.','O(n) time and O(1) auxiliary space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),w=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.maxEvents(a,w));} }','n w followed by n sorted timestamps');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-rate-window',1,'6 3 1 2 3 4 4 7','4',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-rate-window',2,'0 2','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-rate-window',3,'4 1 7 7 8 8','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-rate-window',4,'2 2147483647 -2147483648 2147483647','1',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7-dependency-safety',21,'Advanced','Validate task dependencies','lesson/21/dependency-conflicts','Given n tasks (0..n-1) and directed prerequisite edges u->v, return true if all tasks can be completed (the graph is acyclic); otherwise false. Parallel edges and self-loops are valid inputs.','Original production engineering practice','[["4 3 0 1 0 2 2 3", "true"], ["2 2 0 1 1 0", "false"]]','static boolean acyclic(int n,int[][] edges)','import java.util.*;
class Solution {
 static boolean acyclic(int n,int[][] edges){return false;}
}',ARRAY['Use Kahn’s topological sort with an indegree counter.'],'import java.util.*;
class Solution {
 static boolean acyclic(int n,int[][] edges){List<List<Integer>> g=new ArrayList<>();for(int i=0;i<n;i++)g.add(new ArrayList<>());int[] in=new int[n];for(int[] e:edges){g.get(e[0]).add(e[1]);in[e[1]]++;}Deque<Integer> q=new ArrayDeque<>();for(int i=0;i<n;i++)if(in[i]==0)q.add(i);int count=0;while(!q.isEmpty()){int u=q.remove();count++;for(int v:g.get(u))if(--in[v]==0)q.add(v);}return count==n;}
}','Use Kahn’s topological sort with an indegree counter.','O(n+m) time and O(n+m) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt();int[][] e=new int[m][2];for(int i=0;i<m;i++){e[i][0]=s.nextInt();e[i][1]=s.nextInt();}System.out.println(Solution.acyclic(n,e));} }','n m followed by m prerequisite pairs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-dependency-safety',1,'4 3 0 1 0 2 2 3','true',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-dependency-safety',2,'2 2 0 1 1 0','false',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-dependency-safety',3,'1 1 0 0','false',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7-dependency-safety',4,'3 2 0 1 0 1','true',FALSE);
