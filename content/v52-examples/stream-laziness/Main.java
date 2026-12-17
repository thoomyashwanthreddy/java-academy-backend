import java.util.stream.*;
public class Main {
 public static void main(String[] args) {
   Stream<Integer> numbers=Stream.of(1,2,3).map(n->{ System.out.println("map "+n); return n*2; });
   System.out.println("pipeline built");
   System.out.println(numbers.findFirst().get());
 }
}
