import java.util.*;
public class Main {
 static <T> T first(List<T> items) { return items.get(0); }
 public static void main(String[] args) {
   List<String> names=new ArrayList<>();
   List<Integer> ids=new ArrayList<>();
   names.add("inventory");
   System.out.println(first(names));
   System.out.println(names.getClass().equals(ids.getClass()));
 }
}
