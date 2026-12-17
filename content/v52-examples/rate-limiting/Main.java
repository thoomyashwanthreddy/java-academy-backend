public class Main {
 public static void main(String[] args) {
   int capacity=2,tokens=capacity;
   int[] refill={0,0,0,1};
   for(int add:refill){ tokens=Math.min(capacity,tokens+add); boolean allowed=tokens>0;
     if(allowed) tokens--; System.out.println(allowed); }
 }
}
