import java.util.*;
public class Main {
 public static void main(String[] args) {
   Queue<Integer> deadlines=new PriorityQueue<>();
   deadlines.add(40); deadlines.add(10); deadlines.add(20);
   System.out.println(deadlines.remove());
   System.out.println(deadlines.remove());
 }
}
