-- V23: original deterministic Java examples. Updates content only; existing lesson IDs remain unchanged.
UPDATE lessons SET code_example='
public class Main {
    static class Config { static { System.out.println("initialized"); } static int value=42; }
    public static void main(String[] args) { System.out.println("before"); System.out.println(Config.value); System.out.println(Config.value); }
}
',expected_output='before
initialized
42
42',practice='Replace value with a static final compile-time constant and predict which lines disappear.',content_markdown=content_markdown || '

## Runnable engineering example
Class initialization is lazy on active use; a static initializer runs once per defining class loader. Constant-variable access may avoid initialization.

Experiment: Replace value with a static final compile-time constant and predict which lines disappear.
' WHERE slug='class-loading' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='
public class Main {
    static int count(int[] values) { int total=0; for(int value:values) total+=value; return total; }
    public static void main(String[] args) { int[] a={2,4,6}; System.out.println(count(a)); }
}
',expected_output='12',practice='Sketch the references as count enters and exits. Explain why an unreachable array is eligible for collection but not immediately collected.',content_markdown=content_markdown || '

## Runnable engineering example
The array object is reachable through references; method-local references and primitive values belong to the executing frame in the conceptual JVM model. The JIT may optimize physical allocation.

Experiment: Sketch the references as count enters and exits. Explain why an unreachable array is eligible for collection but not immediately collected.
' WHERE slug='heap-stack-gc' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    public static void main(String[] args) { Map<String,Integer> counts=new HashMap<>(); counts.put(new String("order"),7); System.out.println(counts.get(new String("order"))); }
}
',expected_output='7',practice='Replace the key with a mutable custom key and reason about mutation after insertion.',content_markdown=content_markdown || '

## Runnable engineering example
Hash-based lookup uses consistent hashCode and equals, not object identity. Two equal strings can be distinct references.

Experiment: Replace the key with a mutable custom key and reason about mutation after insertion.
' WHERE slug='object-contract' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='
public class Main {
    public static void main(String[] args) { String a="brew"; String b=new String("brew"); System.out.println(a==b); System.out.println(a.equals(b)); System.out.println(a==b.intern()); }
}
',expected_output='false
true
true',practice='Predict the result of a concatenation of compile-time constants versus runtime concatenation.',content_markdown=content_markdown || '

## Runnable engineering example
Reference equality and value equality answer different questions. Interning returns the canonical equal string; application logic should generally use equals.

Experiment: Predict the result of a concatenation of compile-time constants versus runtime concatenation.
' WHERE slug='string-pool' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    public static void main(String[] args) { List<Integer> a=new ArrayList<>(Arrays.asList(1,2,3)); List<Integer> b=new LinkedList<>(a); a.add(1,9); b.add(1,9); System.out.println(a); System.out.println(a.equals(b)); }
}
',expected_output='[1, 9, 2, 3]
true',practice='Explain why using LinkedList.get(i) inside a loop can be quadratic.',content_markdown=content_markdown || '

## Runnable engineering example
Both lists obey the List contract. ArrayList shifts elements on insertion; LinkedList must first locate an indexed node. Equal values do not imply equal performance.

Experiment: Explain why using LinkedList.get(i) inside a loop can be quadratic.
' WHERE slug='arraylist-linkedlist' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    public static void main(String[] args) { List<Integer> a=Arrays.asList(5,1,5,3); System.out.println(new HashSet<>(a).size()); System.out.println(new TreeSet<>(a)); }
}
',expected_output='3
[1, 3, 5]',practice='Create a comparator comparing only string length. Which strings might TreeSet treat as duplicates?',content_markdown=content_markdown || '

## Runnable engineering example
The hash set uses equality and hashing, while a sorted set uses comparison; comparator equality can collapse distinct objects.

Experiment: Create a comparator comparing only string length. Which strings might TreeSet treat as duplicates?
' WHERE slug='hashset-treeset' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    public static void main(String[] args) { Map<String,Integer> cache=new LinkedHashMap<String,Integer>(4,0.75f,true) { protected boolean removeEldestEntry(Map.Entry<String,Integer> e){return size()>2;} }; cache.put("A",1);cache.put("B",2);cache.get("A");cache.put("C",3);System.out.println(cache.keySet()); }
}
',expected_output='[A, C]',practice='Remove the get call and predict eviction; discuss synchronization and bounded memory.',content_markdown=content_markdown || '

## Runnable engineering example
Access-order makes a hit move its key to the recent end. Evict the eldest entry only after insertion exceeds the capacity. This map is not thread-safe.

Experiment: Remove the get call and predict eviction; discuss synchronization and bounded memory.
' WHERE slug='linkedhashmap' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    public static void main(String[] args) { PriorityQueue<Integer> q=new PriorityQueue<>(Arrays.asList(30,10,20)); while(!q.isEmpty())System.out.println(q.remove()); }
}
',expected_output='10
20
30',practice='Use a reversed comparator to process greatest priority first.',content_markdown=content_markdown || '

## Runnable engineering example
A min-heap exposes the smallest element without sorting all values. Iteration is not sorted; repeated removal establishes priority order.

Experiment: Use a reversed comparator to process greatest priority first.
' WHERE slug='queues-heaps' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    static <T> void copy(List<? extends T> src,List<? super T> dest){for(T x:src)dest.add(x);}
    public static void main(String[] args){List<Number> out=new ArrayList<>();copy(Arrays.asList(1,2),out);System.out.println(out);}
}
',expected_output='[1, 2]',practice='Explain why List<Integer> is not a subtype of List<Number>.',content_markdown=content_markdown || '

## Runnable engineering example
The producer extends T and consumer accepts T or a supertype. Generic types are checked at compile time and erased for most runtime operations.

Experiment: Explain why List<Integer> is not a subtype of List<Number>.
' WHERE slug='generics-type-erasure' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.*;
public class Main {
    static final class Order { final List<String> lines; Order(List<String> in){lines=Collections.unmodifiableList(new ArrayList<>(in));} }
    public static void main(String[] args){List<String> in=new ArrayList<>(Arrays.asList("tea"));Order o=new Order(in);in.add("coffee");System.out.println(o.lines);}
}
',expected_output='[tea]',practice='Remove the copy but retain the wrapper. Predict the result.',content_markdown=content_markdown || '

## Runnable engineering example
A final reference alone does not make its referent immutable. Copy before exposing an unmodifiable view; nested mutable members may require deeper copies.

Experiment: Remove the copy but retain the wrapper. Predict the result.
' WHERE slug='immutability' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.concurrent.atomic.AtomicInteger;
public class Main {
    public static void main(String[] args) throws InterruptedException { AtomicInteger count=new AtomicInteger();Runnable r=()->{for(int i=0;i<1000;i++)count.incrementAndGet();};Thread a=new Thread(r),b=new Thread(r);a.start();b.start();a.join();b.join();System.out.println(count.get()); }
}
',expected_output='2000',practice='Replace with an ordinary shared counter and explain why observed lost updates are nondeterministic.',content_markdown=content_markdown || '

## Runnable engineering example
AtomicInteger makes its increment a single atomic update; volatile visibility alone does not make read-modify-write atomic. join provides a happens-before relationship.

Experiment: Replace with an ordinary shared counter and explain why observed lost updates are nondeterministic.
' WHERE slug='volatile-atomic' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.concurrent.*;
public class Main {
    public static void main(String[] args) throws Exception { CountDownLatch started=new CountDownLatch(1),release=new CountDownLatch(1);ThreadPoolExecutor pool=new ThreadPoolExecutor(1,1,0,TimeUnit.SECONDS,new ArrayBlockingQueue<Runnable>(1));try{pool.execute(()->{started.countDown();try{release.await();}catch(InterruptedException e){Thread.currentThread().interrupt();}});started.await();pool.execute(()->{});try{pool.execute(()->{});}catch(RejectedExecutionException e){System.out.println("overload rejected");}System.out.println("queued="+pool.getQueue().size());}finally{release.countDown();pool.shutdown();pool.awaitTermination(5,TimeUnit.SECONDS);} }
}
',expected_output='overload rejected
queued=1',practice='Change queue capacity to two; predict which submission rejects. Compare fail-fast, backpressure, and caller-runs policies.',content_markdown=content_markdown || '

## Runnable engineering example
With a single blocked worker and one queued task, a third request cannot be accepted. A bounded queue prevents unlimited backlog; rejection is an overload signal, not a universal recovery strategy.

Experiment: Change queue capacity to two; predict which submission rejects. Compare fail-fast, backpressure, and caller-runs policies.
' WHERE slug='pool-sizing' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='
public class Main {
    public static void main(String[] args){ThreadLocal<String> context=new ThreadLocal<>();try{context.set("req-1");System.out.println(context.get());}finally{context.remove();}System.out.println(context.get());}
}
',expected_output='req-1
null',practice='Explain why context does not automatically flow into an arbitrary executor task.',content_markdown=content_markdown || '

## Runnable engineering example
ThreadLocal associates values with a thread, which is not always the lifetime of a request. Remove values in finally for pooled workers.

Experiment: Explain why context does not automatically flow into an arbitrary executor task.
' WHERE slug='threadlocal-context' AND position('## Runnable engineering example' in content_markdown)=0;
UPDATE lessons SET code_example='import java.util.stream.Stream;
public class Main {
    public static void main(String[] args){ Stream<Integer> pipeline=Stream.of(1,2,3).filter(n->{System.out.println("test "+n);return n>1;});System.out.println("created");System.out.println(pipeline.findFirst().get());}
}
',expected_output='created
test 1
test 2
2',practice='Swap findFirst for count and discuss the different terminal question.',content_markdown=content_markdown || '

## Runnable engineering example
Intermediate operations build a lazy pipeline. A short-circuiting terminal operation need not process all elements. Debug side effects are not a general execution contract.

Experiment: Swap findFirst for count and discuss the different terminal question.
' WHERE slug='stream-laziness' AND position('## Runnable engineering example' in content_markdown)=0;
