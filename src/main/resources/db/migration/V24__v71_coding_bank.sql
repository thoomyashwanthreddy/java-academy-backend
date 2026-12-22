-- Original engineering-oriented coding challenges: additive, no prior IDs changed.
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-longest-error-run',21,'Beginner','Longest consecutive error streak','lesson/21/http-method-semantics','Given HTTP status observations, return the longest consecutive run of codes 500 through 599 inclusive. Empty input returns zero.','Original production engineering practice','[["7 500 503 200 502 503 504 200", "3"], ["0", "0"]]','static int longest(int[] a)','import java.util.*;
class Solution {
 static int longest(int[] a){return 0;}
}',ARRAY['Reset the counter on any non-5xx response.'],'import java.util.*;
class Solution {
 static int longest(int[] a){int best=0,current=0;for(int x:a){current=x>=500&&x<600?current+1:0;best=Math.max(best,current);}return best;}
}','Reset the counter on any non-5xx response.','O(n) time, O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.longest(a));} }','n then n status codes');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-longest-error-run',1,'7 500 503 200 502 503 504 200','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-longest-error-run',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-longest-error-run',3,'5 499 500 599 600 500','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-longest-error-run',4,'3 200 429 400','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-distinct-tenants',21,'Beginner','Count duplicate tenant IDs','lesson/21/hashset-treeset','Count the number of distinct tenant IDs that occur at least twice. Case sensitive.','Original production engineering practice','[["6 a b b a a c", "2"], ["0", "0"]]','static int repeated(String[] a)','import java.util.*;
class Solution {
 static int repeated(String[] a){return 0;}
}',ARRAY['Keep two sets: encountered and repeated.'],'import java.util.*;
class Solution {
 static int repeated(String[] a){Set<String> seen=new HashSet<>(),dup=new HashSet<>();for(String x:a)if(!seen.add(x))dup.add(x);return dup.size();}
}','Keep two sets: encountered and repeated.','Expected O(n) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.repeated(a));} }','n then n IDs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-distinct-tenants',1,'6 a b b a a c','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-distinct-tenants',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-distinct-tenants',3,'5 A a A a A','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-distinct-tenants',4,'3 a b c','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-request-budget-window',21,'Intermediate','Longest affordable request window','lesson/21/complexity','Given nonnegative integer costs and a nonnegative long budget, return maximum length of a contiguous window whose total does not exceed budget.','Original production engineering practice','[["5 3 1 2 4 1 6", "3"], ["0 0", "0"]]','static int window(int[] a,long budget)','import java.util.*;
class Solution {
 static int window(int[] a,long budget){return 0;}
}',ARRAY['Nonnegative costs make the sliding-window invariant valid.'],'import java.util.*;
class Solution {
 static int window(int[] a,long budget){long sum=0;int left=0,best=0;for(int right=0;right<a.length;right++){sum+=a[right];while(sum>budget)sum-=a[left++];best=Math.max(best,right-left+1);}return best;}
}','Nonnegative costs make the sliding-window invariant valid.','O(n) time, O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.window(a,s.nextLong()));} }','n then n costs then budget');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-request-budget-window',1,'5 3 1 2 4 1 6','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-request-budget-window',2,'0 0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-request-budget-window',3,'4 0 0 3 0 0','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-request-budget-window',4,'3 2147483647 2147483647 1 4294967294','2',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-p99-nearest-rank',21,'Intermediate','Nearest-rank p99 latency','lesson/21/capacity-estimation','Given nonnegative integer latencies, return nearest-rank p99 (ceil(0.99*n), 1-based), or -1 for empty input.','Original production engineering practice','[["4 20 9 30 1", "30"], ["0", "-1"]]','static int p99(int[] a)','import java.util.*;
class Solution {
 static int p99(int[] a){return -1;}
}',ARRAY['Sort a copy, avoid integer overflow in rank.'],'import java.util.*;
class Solution {
 static int p99(int[] a){if(a.length==0)return -1;int[] b=a.clone();Arrays.sort(b);int rank=(int)((99L*b.length+99)/100);return b[rank-1];}
}','Sort a copy, avoid integer overflow in rank.','O(n log n) time, O(n) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.p99(a));} }','n then n latencies');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-p99-nearest-rank',1,'4 20 9 30 1','30',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-p99-nearest-rank',2,'0','-1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-p99-nearest-rank',3,'3 0 0 0','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-p99-nearest-rank',4,'1 2147483647','2147483647',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-dependency-order',21,'Advanced','Detect a dependency cycle','lesson/21/dependency-conflicts','Given n services numbered 0 to n-1 and directed dependency edges u->v, return true if graph contains a cycle; duplicate edges are allowed.','Original production engineering practice','[["3 3 0 1 1 2 2 0", "true"], ["3 2 0 1 0 2", "false"]]','static boolean cyclic(int n,int[][] edges)','import java.util.*;
class Solution {
 static boolean cyclic(int n,int[][] edges){return false;}
}',ARRAY['Remove vertices with zero indegree; unfinished vertices imply a cycle.'],'import java.util.*;
class Solution {
 static boolean cyclic(int n,int[][] edges){List<List<Integer>> adj=new ArrayList<>();for(int i=0;i<n;i++)adj.add(new ArrayList<>());int[] deg=new int[n];for(int[] e:edges){adj.get(e[0]).add(e[1]);deg[e[1]]++;}Queue<Integer> q=new ArrayDeque<>();for(int i=0;i<n;i++)if(deg[i]==0)q.add(i);int done=0;while(!q.isEmpty()){int u=q.remove();done++;for(int v:adj.get(u))if(--deg[v]==0)q.add(v);}return done!=n;}
}','Remove vertices with zero indegree; unfinished vertices imply a cycle.','O(n+m) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt();int[][] e=new int[m][2];for(int i=0;i<m;i++){e[i][0]=s.nextInt();e[i][1]=s.nextInt();}System.out.println(Solution.cyclic(n,e));} }','n m followed by m edge pairs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-dependency-order',1,'3 3 0 1 1 2 2 0','true',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-dependency-order',2,'3 2 0 1 0 2','false',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-dependency-order',3,'1 1 0 0','true',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-dependency-order',4,'0 0','false',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v71-merge-maintenance',21,'Advanced','Merge overlapping maintenance intervals','lesson/21/complexity','Count merged intervals for closed integer windows [start,end] where start<=end. Intervals sharing an endpoint overlap; adjacent but disjoint intervals do not.','Original production engineering practice','[["4 5 8 1 3 3 5 10 12", "2"], ["0", "0"]]','static int merged(int[][] a)','import java.util.*;
class Solution {
 static int merged(int[][] a){return 0;}
}',ARRAY['Sort by start; extend the end of the current merged group.'],'import java.util.*;
class Solution {
 static int merged(int[][] a){if(a.length==0)return 0;Arrays.sort(a,Comparator.comparingInt(x->x[0]));int count=1,end=a[0][1];for(int i=1;i<a.length;i++){if(a[i][0]>end){count++;end=a[i][1];}else end=Math.max(end,a[i][1]);}return count;}
}','Sort by start; extend the end of the current merged group.','O(n log n) time, O(n) sort space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[][] a=new int[n][2];for(int i=0;i<n;i++){a[i][0]=s.nextInt();a[i][1]=s.nextInt();}System.out.println(Solution.merged(a));} }','n then n start end pairs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-merge-maintenance',1,'4 5 8 1 3 3 5 10 12','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-merge-maintenance',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-merge-maintenance',3,'3 1 1 2 2 2 3','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v71-merge-maintenance',4,'3 -2147483648 -2147483648 0 1 2147483647 2147483647','3',FALSE);
