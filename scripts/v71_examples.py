"""Authored standalone examples. Regenerate additive V23; --test executes only trusted fixtures."""
from pathlib import Path
import json, sys, subprocess,tempfile,shutil
base=Path(__file__).resolve().parents[1]
p=base/'src/main/resources/academy/v6-content.json'
data=json.loads(p.read_text())
rows=[]
def add(slug,body,output,mechanism,experiment,imports=''):
    code=imports+'\npublic class Main {\n'+body+'\n}\n'
    rows.append((slug,code,output,mechanism,experiment))
add('class-loading','    static class Config { static { System.out.println("initialized"); } static int value=42; }\n    public static void main(String[] args) { System.out.println("before"); System.out.println(Config.value); System.out.println(Config.value); }','before\ninitialized\n42\n42','Class initialization is lazy on active use; a static initializer runs once per defining class loader. Constant-variable access may avoid initialization.','Replace value with a static final compile-time constant and predict which lines disappear.')
add('heap-stack-gc','    static int count(int[] values) { int total=0; for(int value:values) total+=value; return total; }\n    public static void main(String[] args) { int[] a={2,4,6}; System.out.println(count(a)); }','12','The array object is reachable through references; method-local references and primitive values belong to the executing frame in the conceptual JVM model. The JIT may optimize physical allocation.','Sketch the references as count enters and exits. Explain why an unreachable array is eligible for collection but not immediately collected.')
add('object-contract','    public static void main(String[] args) { Map<String,Integer> counts=new HashMap<>(); counts.put(new String("order"),7); System.out.println(counts.get(new String("order"))); }','7','Hash-based lookup uses consistent hashCode and equals, not object identity. Two equal strings can be distinct references.','Replace the key with a mutable custom key and reason about mutation after insertion.','import java.util.*;')
add('string-pool','    public static void main(String[] args) { String a="brew"; String b=new String("brew"); System.out.println(a==b); System.out.println(a.equals(b)); System.out.println(a==b.intern()); }','false\ntrue\ntrue','Reference equality and value equality answer different questions. Interning returns the canonical equal string; application logic should generally use equals.','Predict the result of a concatenation of compile-time constants versus runtime concatenation.')
add('arraylist-linkedlist','    public static void main(String[] args) { List<Integer> a=new ArrayList<>(Arrays.asList(1,2,3)); List<Integer> b=new LinkedList<>(a); a.add(1,9); b.add(1,9); System.out.println(a); System.out.println(a.equals(b)); }','[1, 9, 2, 3]\ntrue','Both lists obey the List contract. ArrayList shifts elements on insertion; LinkedList must first locate an indexed node. Equal values do not imply equal performance.','Explain why using LinkedList.get(i) inside a loop can be quadratic.','import java.util.*;')
add('hashset-treeset','    public static void main(String[] args) { List<Integer> a=Arrays.asList(5,1,5,3); System.out.println(new HashSet<>(a).size()); System.out.println(new TreeSet<>(a)); }','3\n[1, 3, 5]','The hash set uses equality and hashing, while a sorted set uses comparison; comparator equality can collapse distinct objects.','Create a comparator comparing only string length. Which strings might TreeSet treat as duplicates?','import java.util.*;')
add('linkedhashmap','    public static void main(String[] args) { Map<String,Integer> cache=new LinkedHashMap<String,Integer>(4,0.75f,true) { protected boolean removeEldestEntry(Map.Entry<String,Integer> e){return size()>2;} }; cache.put("A",1);cache.put("B",2);cache.get("A");cache.put("C",3);System.out.println(cache.keySet()); }','[A, C]','Access-order makes a hit move its key to the recent end. Evict the eldest entry only after insertion exceeds the capacity. This map is not thread-safe.','Remove the get call and predict eviction; discuss synchronization and bounded memory.','import java.util.*;')
add('queues-heaps','    public static void main(String[] args) { PriorityQueue<Integer> q=new PriorityQueue<>(Arrays.asList(30,10,20)); while(!q.isEmpty())System.out.println(q.remove()); }','10\n20\n30','A min-heap exposes the smallest element without sorting all values. Iteration is not sorted; repeated removal establishes priority order.','Use a reversed comparator to process greatest priority first.','import java.util.*;')
add('generics-type-erasure','    static <T> void copy(List<? extends T> src,List<? super T> dest){for(T x:src)dest.add(x);}\n    public static void main(String[] args){List<Number> out=new ArrayList<>();copy(Arrays.asList(1,2),out);System.out.println(out);}','[1, 2]','The producer extends T and consumer accepts T or a supertype. Generic types are checked at compile time and erased for most runtime operations.','Explain why List<Integer> is not a subtype of List<Number>.','import java.util.*;')
add('immutability','    static final class Order { final List<String> lines; Order(List<String> in){lines=Collections.unmodifiableList(new ArrayList<>(in));} }\n    public static void main(String[] args){List<String> in=new ArrayList<>(Arrays.asList("tea"));Order o=new Order(in);in.add("coffee");System.out.println(o.lines);}','[tea]','A final reference alone does not make its referent immutable. Copy before exposing an unmodifiable view; nested mutable members may require deeper copies.','Remove the copy but retain the wrapper. Predict the result.','import java.util.*;')
add('volatile-atomic','    public static void main(String[] args) throws InterruptedException { AtomicInteger count=new AtomicInteger();Runnable r=()->{for(int i=0;i<1000;i++)count.incrementAndGet();};Thread a=new Thread(r),b=new Thread(r);a.start();b.start();a.join();b.join();System.out.println(count.get()); }','2000','AtomicInteger makes its increment a single atomic update; volatile visibility alone does not make read-modify-write atomic. join provides a happens-before relationship.','Replace with an ordinary shared counter and explain why observed lost updates are nondeterministic.','import java.util.concurrent.atomic.AtomicInteger;')
add('pool-sizing','    public static void main(String[] args) throws Exception { CountDownLatch started=new CountDownLatch(1),release=new CountDownLatch(1);ThreadPoolExecutor pool=new ThreadPoolExecutor(1,1,0,TimeUnit.SECONDS,new ArrayBlockingQueue<Runnable>(1));try{pool.execute(()->{started.countDown();try{release.await();}catch(InterruptedException e){Thread.currentThread().interrupt();}});started.await();pool.execute(()->{});try{pool.execute(()->{});}catch(RejectedExecutionException e){System.out.println("overload rejected");}System.out.println("queued="+pool.getQueue().size());}finally{release.countDown();pool.shutdown();pool.awaitTermination(5,TimeUnit.SECONDS);} }','overload rejected\nqueued=1','With a single blocked worker and one queued task, a third request cannot be accepted. A bounded queue prevents unlimited backlog; rejection is an overload signal, not a universal recovery strategy.','Change queue capacity to two; predict which submission rejects. Compare fail-fast, backpressure, and caller-runs policies.','import java.util.concurrent.*;')
add('threadlocal-context','    public static void main(String[] args){ThreadLocal<String> context=new ThreadLocal<>();try{context.set("req-1");System.out.println(context.get());}finally{context.remove();}System.out.println(context.get());}','req-1\nnull','ThreadLocal associates values with a thread, which is not always the lifetime of a request. Remove values in finally for pooled workers.','Explain why context does not automatically flow into an arbitrary executor task.')
add('stream-laziness','    public static void main(String[] args){ Stream<Integer> pipeline=Stream.of(1,2,3).filter(n->{System.out.println("test "+n);return n>1;});System.out.println("created");System.out.println(pipeline.findFirst().get());}','created\ntest 1\ntest 2\n2','Intermediate operations build a lazy pipeline. A short-circuiting terminal operation need not process all elements. Debug side effects are not a general execution contract.','Swap findFirst for count and discuss the different terminal question.','import java.util.stream.Stream;')
q=lambda v:"'"+str(v).replace("'","''")+"'"
sql=['-- V23: original deterministic Java examples. Updates content only; existing lesson IDs remain unchanged.']
for slug,code,out,mechanism,experiment in rows:
    c=data['CATALOG'][slug]
    block='\n\n## Runnable engineering example\n'+mechanism+'\n\nExperiment: '+experiment+'\n'
    if '## Runnable engineering example' not in c['markdown']:
        if '## Production case study' in c['markdown']:
            c['markdown']=c['markdown'].replace('\n\n## Production case study',block+'\n\n## Production case study',1)
        else:c['markdown']+=block
    c.update(code=code,output=out,labLabel='Runnable Java example',practice=experiment)
    sql.append("UPDATE lessons SET code_example="+q(code)+",expected_output="+q(out)+",practice="+q(experiment)+",content_markdown=content_markdown || "+q(block)+" WHERE slug="+q(slug)+" AND position('## Runnable engineering example' in content_markdown)=0;")
    if '--test' in sys.argv:
        with tempfile.TemporaryDirectory() as td:
            src=Path(td)/'Main.java';src.write_text(code)
            if shutil.which('javac'):
                subprocess.run(['javac','--release','8',str(src)],check=True,capture_output=True,timeout=20)
                cmd=['java','-cp',td,'Main']
            else:cmd=['java',str(src)]
            result=subprocess.run(cmd,check=True,capture_output=True,text=True,timeout=20)
            assert result.stdout.strip()==out,(slug,result.stdout,out)
encoded='\n'.join(sql)+'\n'
mig=base/'src/main/resources/db/migration/V23__v71_runnable_examples.sql'
if '--check' in sys.argv:
    assert mig.read_text()==encoded
    assert p.read_text()==json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n'
else:
    mig.write_text(encoded);p.write_text(json.dumps(data,ensure_ascii=False,separators=(',',':'))+'\n')
print('PASS',len(rows),'runnable examples', '(executed on installed JDK; --release 8 where javac available)' if '--test' in sys.argv else '')
