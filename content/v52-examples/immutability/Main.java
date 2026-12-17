import java.util.*;
public class Main {
 static final class Order {
   private final List<String> items;
   Order(List<String> items) { this.items=Collections.unmodifiableList(new ArrayList<>(items)); }
   List<String> items() { return items; }
 }
 public static void main(String[] args) {
   List<String> input=new ArrayList<>(Arrays.asList("book"));
   Order order=new Order(input); input.add("pen");
   System.out.println(order.items());
 }
}
