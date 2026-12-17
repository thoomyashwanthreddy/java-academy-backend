import java.util.*;
public class Main {
 public static void main(String[] args) {
   Set<Integer> seen=new HashSet<>(Arrays.asList(5,1,3,5));
   NavigableSet<Integer> sorted=new TreeSet<>(seen);
   System.out.println(seen.size());
   System.out.println(sorted.ceiling(2));
   System.out.println(sorted);
 }
}
