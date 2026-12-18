-- Six additional Java 21 runner-backed DSA exercises, independent of the existing 1,017-entry catalog.
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-rolling', 21, 'Beginner', 'Rolling maximum revenue', 'dsa-topic/window-fixed', 'Return the largest sum of k consecutive integer values. Assume 1 ≤ k ≤ n; use long for the sum.', 'Original DSA exercise', '[[''5 3 2 5 1 8 3'', ''14''], [''3 2 -4 -2 -8'', ''-6'']]', 'static long maxWindow(int[] a,int k)', 'import java.util.*;
class Solution {
 static long maxWindow(int[] a,int k){return 0;}
}', ARRAY['Maintain a rolling sum.'], 'import java.util.*;
class Solution {
 static long maxWindow(int[] a,int k){long sum=0;for(int i=0;i<k;i++)sum+=a[i];long best=sum;for(int i=k;i<a.length;i++){sum+=(long)a[i]-a[i-k];best=Math.max(best,sum);}return best;}
}', 'Maintain a rolling sum.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),k=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.maxWindow(a,k));} }', 'n k followed by n integers');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-rolling',1,'5 3 2 5 1 8 3','14',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-rolling',2,'3 2 -4 -2 -8','-6',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-rolling',3,'2 2 2147483647 2147483647','4294967294',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-rolling',4,'1 1 -9','-9',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-bounds', 21, 'Intermediate', 'First occurrence in sorted data', 'dsa-topic/lower-bound', 'Return the first index whose value equals target, or -1.', 'Original DSA exercise', '[[''4 2 1 2 2 4'', ''1''], [''0 5'', ''-1'']]', 'static int firstIndex(int[] a,int target)', 'import java.util.*;
class Solution {
 static int firstIndex(int[] a,int target){return -1;}
}', ARRAY['Search a half-open interval for the first value at least target.'], 'import java.util.*;
class Solution {
 static int firstIndex(int[] a,int target){int l=0,r=a.length;while(l<r){int m=l+(r-l)/2;if(a[m]<target)l=m+1;else r=m;}return l<a.length&&a[l]==target?l:-1;}
}', 'Search a half-open interval for the first value at least target.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),target=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.firstIndex(a,target));} }', 'n target followed by n sorted integers');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-bounds',1,'4 2 1 2 2 4','1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-bounds',2,'0 5','-1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-bounds',3,'4 9 1 2 3 4','-1',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-bounds',4,'4 -1 -1 -1 0 2','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-ledger', 21, 'Intermediate', 'Unique transaction aggregation', 'dsa-topic/hashset', 'Count unique transaction identifiers, ignoring exact repeated IDs.', 'Original DSA exercise', '[[''3 A B A'', ''2''], [''0'', ''0'']]', 'static int uniqueCount(List<String> ids)', 'import java.util.*;
class Solution {
 static int uniqueCount(List<String> ids){return 0;}
}', ARRAY['Use a set to track membership.'], 'import java.util.*;
class Solution {
 static int uniqueCount(List<String> ids){return new HashSet<>(ids).size();}
}', 'Use a set to track membership.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();List<String> ids=new ArrayList<>();for(int i=0;i<n;i++)ids.add(s.next());System.out.println(Solution.uniqueCount(ids));} }', 'n followed by n whitespace-delimited case-sensitive IDs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-ledger',1,'3 A B A','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-ledger',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-ledger',3,'5 c C c C c','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-ledger',4,'4 a b c d','4',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-intervals', 21, 'Intermediate', 'Nonoverlapping reservations', 'dsa-topic/intervals', 'Merge overlapping closed intervals; touching endpoints count as overlap.', 'Original DSA exercise', '[[''3 1 3 3 5 7 9'', ''[[1, 5], [7, 9]]''], [''0'', ''[]'']]', 'static int[][] merge(int[][] ranges)', 'import java.util.*;
class Solution {
 static int[][] merge(int[][] ranges){return new int[0][];}
}', ARRAY['Sort by the beginning of each interval.'], 'import java.util.*;
class Solution {
 static int[][] merge(int[][] a){Arrays.sort(a,Comparator.comparingInt(x->x[0]));List<int[]> out=new ArrayList<>();for(int[] x:a){if(out.isEmpty()||out.get(out.size()-1)[1]<x[0])out.add(x.clone());else out.get(out.size()-1)[1]=Math.max(out.get(out.size()-1)[1],x[1]);}return out.toArray(int[][]::new);}
}', 'Sort by the beginning of each interval.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[][] a=new int[n][2];for(int i=0;i<n;i++){a[i][0]=s.nextInt();a[i][1]=s.nextInt();}System.out.println(Arrays.deepToString(Solution.merge(a)));} }', 'n followed by n start/end pairs; print sorted merged ranges using Arrays.deepToString');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-intervals',1,'3 1 3 3 5 7 9','[[1, 5], [7, 9]]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-intervals',2,'0','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-intervals',3,'4 8 9 2 3 1 5 4 7','[[1, 7], [8, 9]]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-intervals',4,'2 -4 -1 -1 0','[[-4, 0]]',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-lru', 21, 'Advanced', 'Bounded recency cache', 'dsa-topic/lru', 'Implement a capacity-two access-order cache; evict the least recently used key after insertion. Return the evicted keys in order. A get on a missing key does not insert it.', 'Original DSA exercise', '[[''4 P:A P:B G:A P:C'', ''[B]''], [''1 G:missing'', ''[]'']]', 'static List<String> evictions(String[] ops)', 'import java.util.*;
class Solution {
 static List<String> evictions(String[] ops){return List.of();}
}', ARRAY['Every successful access updates recency.'], 'import java.util.*;
class Solution {
 static List<String> evictions(String[] ops){LinkedHashMap<String,Integer> map=new LinkedHashMap<>(4,.75f,true);List<String> out=new ArrayList<>();for(String op:ops){String key=op.substring(2);if(op.startsWith("G:")){map.get(key);}else{map.put(key,1);if(map.size()>2){String old=map.keySet().iterator().next();map.remove(old);out.add(old);}}}return out;}
}', 'Every successful access updates recency.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] ops=new String[n];for(int i=0;i<n;i++)ops[i]=s.next();System.out.println(Solution.evictions(ops));} }', 'n followed by n operations P:key or G:key; return evicted keys, in order');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-lru',1,'4 P:A P:B G:A P:C','[B]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-lru',2,'1 G:missing','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-lru',3,'5 P:A P:B P:A P:C P:D','[B, A]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-lru',4,'4 P:A P:B G:X P:C','[A]',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v6-routes', 21, 'Advanced', 'Shortest unweighted path', 'dsa-topic/graph-bfs', 'Compute the minimum edge count from a source vertex to target, or -1 if unreachable.', 'Original DSA exercise', '[[''4 3 0 3 0 1 0 2 2 3'', ''2''], [''2 0 0 1'', ''-1'']]', 'static int distance(List<List<Integer>> adj,int source,int target)', 'import java.util.*;
class Solution {
 static int distance(List<List<Integer>> adj,int source,int target){return -1;}
}', ARRAY['BFS visits vertices in distance order.'], 'import java.util.*;
class Solution {
 static int distance(List<List<Integer>> adj,int source,int target){int[] dist=new int[adj.size()];Arrays.fill(dist,-1);ArrayDeque<Integer> q=new ArrayDeque<>();q.add(source);dist[source]=0;while(!q.isEmpty()){int u=q.remove();if(u==target)return dist[u];for(int v:adj.get(u))if(dist[v]<0){dist[v]=dist[u]+1;q.add(v);}}return -1;}
}', 'BFS visits vertices in distance order.', 'Use the pattern described in the related topic.', 'public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt(),source=s.nextInt(),target=s.nextInt();List<List<Integer>> adj=new ArrayList<>();for(int i=0;i<n;i++)adj.add(new ArrayList<>());for(int i=0;i<m;i++)adj.get(s.nextInt()).add(s.nextInt());System.out.println(Solution.distance(adj,source,target));} }', 'n m source target followed by m directed edges');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-routes',1,'4 3 0 3 0 1 0 2 2 3','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-routes',2,'2 0 0 1','-1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-routes',3,'3 3 0 2 0 1 1 0 1 2','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v6-routes',4,'1 0 0 0','0',FALSE);
