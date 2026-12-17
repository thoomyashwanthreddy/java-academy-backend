import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.IntStream;
public class Main {
 public static void main(String[] args) {
   AtomicInteger counter=new AtomicInteger();
   IntStream.range(0,1000).parallel().forEach(i->counter.incrementAndGet());
   System.out.println(counter.get());
 }
}
