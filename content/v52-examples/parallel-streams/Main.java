import java.util.stream.*;
public class Main {
 public static void main(String[] args) {
   int sum=IntStream.rangeClosed(1,4).parallel().sum();
   System.out.println(sum);
 }
}
