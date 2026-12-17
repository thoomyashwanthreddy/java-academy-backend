public class Main {
 static class Service { String handle(Object x) { return "base object"; } }
 static class Child extends Service {
   @Override String handle(Object x) { return "child object"; }
   String handle(String x) { return "child string"; }
 }
 public static void main(String[] args) {
   Service s=new Child();
   System.out.println(s.handle("request"));
   System.out.println(new Child().handle("request"));
 }
}
