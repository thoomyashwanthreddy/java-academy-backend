import java.util.*;
public class Main {
 public static void main(String[] args) {
   int[] ids={7,3,7,4}; Set<Integer> seen=new HashSet<>();
   for(int id:ids) if(!seen.add(id)) { System.out.println(id); break; }
 }
}
