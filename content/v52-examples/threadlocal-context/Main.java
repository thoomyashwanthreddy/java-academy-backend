public class Main {
 static final ThreadLocal<String> requestId=new ThreadLocal<>();
 public static void main(String[] args) {
   try { requestId.set("request-42"); System.out.println(requestId.get()); }
   finally { requestId.remove(); }
   System.out.println(requestId.get());
 }
}
