import java.util.*;
public class Main {
 static final class Customer {
   private final int id;
   Customer(int id) { this.id=id; }
   @Override public boolean equals(Object value) {
     return value instanceof Customer && ((Customer)value).id==id;
   }
   @Override public int hashCode() { return Integer.hashCode(id); }
 }
 public static void main(String[] args) {
   Set<Customer> customers=new HashSet<>();
   customers.add(new Customer(42));
   System.out.println(customers.contains(new Customer(42)));
 }
}
