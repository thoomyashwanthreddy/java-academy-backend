import java.lang.annotation.*;
public class Main {
 @Retention(RetentionPolicy.RUNTIME) @interface Audited {}
 @Audited static class PaymentService {}
 public static void main(String[] args) {
   System.out.println(PaymentService.class.isAnnotationPresent(Audited.class));
 }
}
