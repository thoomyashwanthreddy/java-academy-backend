-- Original engineering-oriented coding challenges: additive, no prior IDs changed.
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-balance-ledger',21,'Beginner','Reconcile signed ledger balances','lesson/21/java-types','Return the exact sum of signed integer transaction amounts using long. Empty input yields zero.','Original production engineering practice','[["4 10 -2 8 -6", "10"], ["0", "0"]]','static long balance(int[] a)','import java.util.*;
class Solution {
 static long balance(int[] a){return 0L;}
}',ARRAY['Widen before accumulating.'],'import java.util.*;
class Solution {
 static long balance(int[] a){long sum=0;for(int x:a)sum+=x;return sum;}
}','Widen before accumulating.','O(n) time; O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.balance(a));} }','n then n signed integers');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-balance-ledger',1,'4 10 -2 8 -6','10',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-balance-ledger',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-balance-ledger',3,'2 2147483647 2147483647','4294967294',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-balance-ledger',4,'2 -2147483648 -1','-2147483649',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-unique-endpoints',21,'Beginner','Count distinct endpoint names','lesson/21/hashset-treeset','Count distinct case-sensitive endpoint strings.','Original production engineering practice','[["5 /a /b /a /c /b", "3"], ["0", "0"]]','static int unique(String[] a)','import java.util.*;
class Solution {
 static int unique(String[] a){return 0;}
}',ARRAY['A Set represents membership.'],'import java.util.*;
class Solution {
 static int unique(String[] a){return new HashSet<>(Arrays.asList(a)).size();}
}','A Set represents membership.','Expected O(n) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.unique(a));} }','n then n names');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-unique-endpoints',1,'5 /a /b /a /c /b','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-unique-endpoints',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-unique-endpoints',3,'3 A a A','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-unique-endpoints',4,'4 foo foo foo foo','1',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-http-status-class',21,'Beginner','Summarize failed HTTP requests','lesson/21/http-method-semantics','Count status codes from 400 through 599 inclusive; inputs are integer observations and other values are ignored.','Original production engineering practice','[["5 200 404 503 301 500", "3"], ["0", "0"]]','static int failures(int[] a)','import java.util.*;
class Solution {
 static int failures(int[] a){return 0;}
}',ARRAY['Check both bounds.'],'import java.util.*;
class Solution {
 static int failures(int[] a){int count=0;for(int x:a)if(x>=400&&x<600)count++;return count;}
}','Check both bounds.','O(n) time; O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.failures(a));} }','n then n status codes');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-http-status-class',1,'5 200 404 503 301 500','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-http-status-class',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-http-status-class',3,'4 399 400 599 600','2',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-http-status-class',4,'3 200 201 204','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-normalize-whitespace',21,'Beginner','Normalize log message tokens','lesson/21/strings','Trim the input line and collapse every run of whitespace into one ASCII space. Blank input returns the empty string.','Original production engineering practice','[["  hello   java  ", "hello java"], ["   ", ""]]','static String normalize(String input)','import java.util.*;
class Solution {
 static String normalize(String input){return "";}
}',ARRAY['Strip edges before replacing whitespace runs.'],'import java.util.*;
class Solution {
 static String normalize(String input){return input.strip().replaceAll("\\s+"," ");}
}','Strip edges before replacing whitespace runs.','O(n) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);System.out.println(Solution.normalize(s.nextLine()));} }','one line');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-normalize-whitespace',1,'  hello   java  ','hello java',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-normalize-whitespace',2,'   ','',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-normalize-whitespace',3,'A	B C','A B C',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-normalize-whitespace',4,'one','one',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-bounded-page',21,'Beginner','Calculate page count without overflow','lesson/21/rest-pagination','For nonnegative long total and positive long page size, compute the number of pages needed. Avoid overflow.','Original production engineering practice','[["101 20", "6"], ["0 10", "0"]]','static long pages(long total,long size)','import java.util.*;
class Solution {
 static long pages(long total,long size){return 0L;}
}',ARRAY['Quotient plus a nonzero remainder.'],'import java.util.*;
class Solution {
 static long pages(long total,long size){return total/size+(total%size==0?0:1);}
}','Quotient plus a nonzero remainder.','O(1) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);System.out.println(Solution.pages(s.nextLong(),s.nextLong()));} }','total pageSize');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-bounded-page',1,'101 20','6',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-bounded-page',2,'0 10','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-bounded-page',3,'100 20','5',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-bounded-page',4,'9223372036854775807 2','4611686018427387904',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-retryable-status',21,'Beginner','Select retryable HTTP responses','lesson/21/retry-dlq','Return counts for 429, 502, 503 and 504 only. This is an exercise policy, not a universal retry rule.','Original production engineering practice','[["7 429 502 503 504 500 401 200", "4"], ["0", "0"]]','static int retryable(int[] a)','import java.util.*;
class Solution {
 static int retryable(int[] a){return 0;}
}',ARRAY['Use explicit policy rather than all 5xx.'],'import java.util.*;
class Solution {
 static int retryable(int[] a){int n=0;for(int x:a)if(x==429||x==502||x==503||x==504)n++;return n;}
}','Use explicit policy rather than all 5xx.','O(n) time; O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.retryable(a));} }','n then n codes');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-retryable-status',1,'7 429 502 503 504 500 401 200','4',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-retryable-status',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-retryable-status',3,'3 503 503 503','3',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-retryable-status',4,'3 408 400 501','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-first-duplicate',21,'Intermediate','Find the first duplicate request ID','lesson/21/collections','Return the ID whose second occurrence appears first, or NONE if no duplicate. NONE is reserved, not an ID.','Original production engineering practice','[["5 A B B A C", "B"], ["0", "NONE"]]','static String first(String[] a)','import java.util.*;
class Solution {
 static String first(String[] a){return "NONE";}
}',ARRAY['Process in encounter order.'],'import java.util.*;
class Solution {
 static String first(String[] a){Set<String> seen=new HashSet<>();for(String x:a)if(!seen.add(x))return x;return "NONE";}
}','Process in encounter order.','Expected O(n) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.first(a));} }','n then n IDs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-first-duplicate',1,'5 A B B A C','B',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-first-duplicate',2,'0','NONE',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-first-duplicate',3,'3 a A a','a',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-first-duplicate',4,'3 q w e','NONE',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-top-error',21,'Intermediate','Most frequent error label','lesson/21/stream-collectors','Return the most frequent token; ties choose the lexicographically smallest. Empty input returns NONE.','Original production engineering practice','[["5 B A B A C", "A"], ["0", "NONE"]]','static String top(String[] a)','import java.util.*;
class Solution {
 static String top(String[] a){return "NONE";}
}',ARRAY['Count then inspect a deterministic ordering.'],'import java.util.*;
class Solution {
 static String top(String[] a){Map<String,Integer> counts=new TreeMap<>();for(String x:a)counts.merge(x,1,Integer::sum);String best="NONE";int count=0;for(var x:counts.entrySet())if(x.getValue()>count){best=x.getKey();count=x.getValue();}return best;}
}','Count then inspect a deterministic ordering.','O(n log distinct) time, O(distinct) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.top(a));} }','n then n labels');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-top-error',1,'5 B A B A C','A',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-top-error',2,'0','NONE',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-top-error',3,'4 D D D C','D',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-top-error',4,'3 Z Y X','X',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-merge-timestamp',21,'Intermediate','Merge two ordered timestamp streams','lesson/21/queues-heaps','Merge two sorted integer sequences, preserving all duplicates. Return Java list notation.','Original production engineering practice','[["3 3 1 4 7 2 4 9", "[1, 2, 4, 4, 7, 9]"], ["0 0", "[]"]]','static List<Integer> merge(int[] a,int[] b)','import java.util.*;
class Solution {
 static List<Integer> merge(int[] a,int[] b){return List.of();}
}',ARRAY['Maintain two positions.'],'import java.util.*;
class Solution {
 static List<Integer> merge(int[] a,int[] b){List<Integer> out=new ArrayList<>();int i=0,j=0;while(i<a.length||j<b.length)out.add(j==b.length||(i<a.length&&a[i]<=b[j])?a[i++]:b[j++]);return out;}
}','Maintain two positions.','O(n+m) time and result space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt();int[] a=new int[n],b=new int[m];for(int i=0;i<n;i++)a[i]=s.nextInt();for(int i=0;i<m;i++)b[i]=s.nextInt();System.out.println(Solution.merge(a,b));} }','n m then n sorted and m sorted values');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-merge-timestamp',1,'3 3 1 4 7 2 4 9','[1, 2, 4, 4, 7, 9]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-merge-timestamp',2,'0 0','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-merge-timestamp',3,'0 2 -2 0','[-2, 0]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-merge-timestamp',4,'2 1 1 1 1','[1, 1, 1]',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-sorted-range',21,'Intermediate','Count timestamps in an inclusive range','lesson/21/complexity','Given sorted int values and lower<=upper, count values in the inclusive range without scanning the array.','Original production engineering practice','[["5 1 2 2 3 4 2 3", "3"], ["0 1 4", "0"]]','static int count(int[] a,int lower,int upper)','import java.util.*;
class Solution {
 static int count(int[] a,int lower,int upper){return 0;}
}',ARRAY['Subtract two lower bounds using long for upper+1.'],'import java.util.*;
class Solution {
 static int count(int[] a,int lower,int upper){return bound(a,(long)upper+1)-bound(a,lower); } static int bound(int[] a,long x){int l=0,r=a.length;while(l<r){int m=l+(r-l)/2;if(a[m]<x)l=m+1;else r=m;}return l;}
}','Subtract two lower bounds using long for upper+1.','O(log n) time and O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.count(a,s.nextInt(),s.nextInt()));} }','n sorted values then lower upper');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-sorted-range',1,'5 1 2 2 3 4 2 3','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-sorted-range',2,'0 1 4','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-sorted-range',3,'2 0 2147483647 2147483647 2147483647','1',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-sorted-range',4,'3 2 3 4 -3 0','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-longest-healthy',21,'Intermediate','Longest uninterrupted healthy period','lesson/21/metrics-slos','Given request statuses (1 healthy, 0 unhealthy), return length of the longest consecutive run of 1s.','Original production engineering practice','[["7 1 1 0 1 1 1 0", "3"], ["0", "0"]]','static int longest(int[] a)','import java.util.*;
class Solution {
 static int longest(int[] a){return 0;}
}',ARRAY['Reset run at a failure.'],'import java.util.*;
class Solution {
 static int longest(int[] a){int run=0,best=0;for(int x:a){run=x==1?run+1:0;best=Math.max(best,run);}return best;}
}','Reset run at a failure.','O(n) time and O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.longest(a));} }','n then n binary observations');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-longest-healthy',1,'7 1 1 0 1 1 1 0','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-longest-healthy',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-longest-healthy',3,'4 0 0 0 0','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-longest-healthy',4,'3 1 1 1','3',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-cache-evictions',21,'Advanced','Count LRU cache misses','lesson/21/cache-strategies','Given capacity c>=0 and a sequence of keys, count misses in an initially empty least-recently-used cache. Capacity zero always misses.','Original production engineering practice','[["2 6 A B A C B A", "5"], ["0 3 A A A", "3"]]','static int misses(int c,String[] a)','import java.util.*;
class Solution {
 static int misses(int c,String[] a){return 0;}
}',ARRAY['Use access-order LinkedHashMap; Java 21 supplies pollFirstEntry.'],'import java.util.*;
class Solution {
 static int misses(int c,String[] a){LinkedHashMap<String,Boolean> cache=new LinkedHashMap<>(16,.75f,true);int misses=0;for(String k:a){if(cache.get(k)==null){misses++;if(c>0){cache.put(k,true);if(cache.size()>c)cache.pollFirstEntry();}}}return misses;}
}','Use access-order LinkedHashMap; Java 21 supplies pollFirstEntry.','Expected O(n) time and O(c) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int c=s.nextInt();int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.misses(c,a));} }','capacity n then keys');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-cache-evictions',1,'2 6 A B A C B A','5',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-cache-evictions',2,'0 3 A A A','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-cache-evictions',3,'3 0','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-cache-evictions',4,'1 3 A A B','2',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-partition-skew',21,'Intermediate','Measure partition imbalance','lesson/21/kafka-partitions','Count items assigned to partitions using floorMod(key,p), p>0; return max count minus min count including empty partitions.','Original production engineering practice','[["3 5 0 3 6 1 2", "2"], ["4 0", "0"]]','static int skew(int p,int[] a)','import java.util.*;
class Solution {
 static int skew(int p,int[] a){return 0;}
}',ARRAY['Use floorMod for negative keys.'],'import java.util.*;
class Solution {
 static int skew(int p,int[] a){int[] counts=new int[p];for(int x:a)counts[Math.floorMod(x,p)]++;int lo=Integer.MAX_VALUE,hi=0;for(int x:counts){lo=Math.min(lo,x);hi=Math.max(hi,x);}return hi-lo;}
}','Use floorMod for negative keys.','O(n+p) time and O(p) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int p=s.nextInt();int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.skew(p,a));} }','p n then n integer keys');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-partition-skew',1,'3 5 0 3 6 1 2','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-partition-skew',2,'4 0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-partition-skew',3,'2 2 -1 -2','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-partition-skew',4,'1 4 5 8 9 10','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-dependency-layers',21,'Advanced','Determine parallel build stages','lesson/21/maven-lifecycle','Given n tasks and edges u->v, return the minimum number of unit-duration parallel stages with unlimited workers, or -1 for a cycle. Empty graph has zero stages.','Original production engineering practice','[["4 3 0 1 0 2 2 3", "3"], ["2 2 0 1 1 0", "-1"]]','static int stages(int n,int[][] e)','import java.util.*;
class Solution {
 static int stages(int n,int[][] e){return 0;}
}',ARRAY['Process one frontier per stage.'],'import java.util.*;
class Solution {
 static int stages(int n,int[][] e){List<List<Integer>> g=new ArrayList<>();for(int i=0;i<n;i++)g.add(new ArrayList<>());int[] in=new int[n];for(int[] x:e){g.get(x[0]).add(x[1]);in[x[1]]++;}Deque<Integer> q=new ArrayDeque<>();for(int i=0;i<n;i++)if(in[i]==0)q.add(i);int done=0,layers=0;while(!q.isEmpty()){int size=q.size();layers++;while(size-->0){int u=q.remove();done++;for(int v:g.get(u))if(--in[v]==0)q.add(v);}}return done==n?layers:-1;}
}','Process one frontier per stage.','O(n+m) time and space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt(),m=s.nextInt();int[][] e=new int[m][2];for(int i=0;i<m;i++){e[i][0]=s.nextInt();e[i][1]=s.nextInt();}System.out.println(Solution.stages(n,e));} }','n m then directed edges');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-dependency-layers',1,'4 3 0 1 0 2 2 3','3',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-dependency-layers',2,'2 2 0 1 1 0','-1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-dependency-layers',3,'0 0','0',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-dependency-layers',4,'4 0','1',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-peak-concurrency',21,'Advanced','Peak overlapping requests','lesson/21/pool-sizing','Each request has integer start < end; intervals are half-open [start,end). Return maximum active requests.','Original production engineering practice','[["3 1 5 2 4 4 6", "2"], ["0", "0"]]','static int peak(int[][] a)','import java.util.*;
class Solution {
 static int peak(int[][] a){return 0;}
}',ARRAY['Aggregate all changes at the same timestamp.'],'import java.util.*;
class Solution {
 static int peak(int[][] a){TreeMap<Integer,Integer> events=new TreeMap<>();for(int[] x:a){events.merge(x[0],1,Integer::sum);events.merge(x[1],-1,Integer::sum);}int active=0,max=0;for(int d:events.values()){active+=d;max=Math.max(max,active);}return max;}
}','Aggregate all changes at the same timestamp.','O(n log n) time and O(n) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[][] a=new int[n][2];for(int i=0;i<n;i++){a[i][0]=s.nextInt();a[i][1]=s.nextInt();}System.out.println(Solution.peak(a));} }','n then start end pairs');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-peak-concurrency',1,'3 1 5 2 4 4 6','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-peak-concurrency',2,'0','0',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-peak-concurrency',3,'2 0 1 1 2','1',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-peak-concurrency',4,'3 -2 5 -2 5 -2 5','3',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-adjacent-dedup',21,'Beginner','Collapse consecutive event duplicates','lesson/21/message-idempotency','Return keys after removing only consecutive duplicates; nonconsecutive repeats remain.','Original production engineering practice','[["6 A A B A A C", "[A, B, A, C]"], ["0", "[]"]]','static List<String> collapse(String[] a)','import java.util.*;
class Solution {
 static List<String> collapse(String[] a){return List.of();}
}',ARRAY['Compare with last emitted value, not global membership.'],'import java.util.*;
class Solution {
 static List<String> collapse(String[] a){List<String> out=new ArrayList<>();for(String k:a)if(out.isEmpty()||!out.getLast().equals(k))out.add(k);return out;}
}','Compare with last emitted value, not global membership.','O(n) time and result space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();String[] a=new String[n];for(int i=0;i<n;i++)a[i]=s.next();System.out.println(Solution.collapse(a));} }','n then n event keys');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-adjacent-dedup',1,'6 A A B A A C','[A, B, A, C]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-adjacent-dedup',2,'0','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-adjacent-dedup',3,'3 a A a','[a, A, a]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-adjacent-dedup',4,'3 Z Z Z','[Z]',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-prefix-budget',21,'Intermediate','Find first budget breach','lesson/21/capacity-estimation','Return the first zero-based index where cumulative nonnegative int usage exceeds long budget>=0, or -1.','Original production engineering practice','[["4 3 4 5 1 7", "2"], ["0 0", "-1"]]','static int breach(int[] a,long budget)','import java.util.*;
class Solution {
 static int breach(int[] a,long budget){return -1;}
}',ARRAY['Check before adding; equality is allowed.'],'import java.util.*;
class Solution {
 static int breach(int[] a,long budget){long used=0;for(int i=0;i<a.length;i++){if(a[i]>budget-used)return i;used+=a[i];}return -1;}
}','Check before adding; equality is allowed.','O(n) time; O(1) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.breach(a,s.nextLong()));} }','n then n usages then budget');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-prefix-budget',1,'4 3 4 5 1 7','2',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-prefix-budget',2,'0 0','-1',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-prefix-budget',3,'2 2147483647 2147483647 4294967294','-1',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-prefix-budget',4,'1 1 0','0',FALSE);
INSERT INTO coding_problems(id,version,difficulty,title,topic,task,context,example,signature,starter,hints,solution,explanation,complexity,harness,input_format) VALUES('v7x-largest-k-latencies',21,'Advanced','Find largest K durations','lesson/21/queues-heaps','Return the k largest integer durations in descending order (0<=k<=n), keeping duplicates.','Original production engineering practice','[["6 3 7 2 7 1 4 3", "[7, 7, 4]"], ["0 0", "[]"]]','static List<Integer> largest(int[] a,int k)','import java.util.*;
class Solution {
 static List<Integer> largest(int[] a,int k){return List.of();}
}',ARRAY['Maintain a min-heap of at most k items.'],'import java.util.*;
class Solution {
 static List<Integer> largest(int[] a,int k){PriorityQueue<Integer> q=new PriorityQueue<>();for(int x:a){if(k==0)break;q.add(x);if(q.size()>k)q.remove();}List<Integer> out=new ArrayList<>(q);out.sort(Comparator.reverseOrder());return out;}
}','Maintain a min-heap of at most k items.','O(n log(k+1)) time and O(k) space.','public class Main { public static void main(String[] args){Scanner s=new Scanner(System.in);int n=s.nextInt();int[] a=new int[n];for(int i=0;i<n;i++)a[i]=s.nextInt();System.out.println(Solution.largest(a,s.nextInt()));} }','n then n durations then k');
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-largest-k-latencies',1,'6 3 7 2 7 1 4 3','[7, 7, 4]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-largest-k-latencies',2,'0 0','[]',TRUE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-largest-k-latencies',3,'3 1 2 3 0','[]',FALSE);
INSERT INTO coding_tests(problem_id,test_index,stdin,expected,visible) VALUES('v7x-largest-k-latencies',4,'3 9 9 2 3','[9, 9, 2]',FALSE);
