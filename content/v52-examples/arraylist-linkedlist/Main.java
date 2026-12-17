import java.util.*;
public class Main {
 public static void main(String[] args) {
   List<String> list=new ArrayList<>(Arrays.asList("A","B","C"));
   Deque<String> queue=new ArrayDeque<>(list);
   System.out.println(list.get(1));
   System.out.println(queue.removeFirst());
   System.out.println(queue.peekFirst());
 }
}
