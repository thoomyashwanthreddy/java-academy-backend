public class Main {
 public static void main(String[] args) {
   String a="order", b="order", c=new String("order");
   System.out.println(a==b);
   System.out.println(a==c);
   System.out.println(a.equals(c));
 }
}
