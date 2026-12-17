public class Main {
 interface PricePolicy { int discount(int amount); }
 static abstract class Checkout {
   private final PricePolicy policy;
   Checkout(PricePolicy policy) { this.policy=policy; }
   int total(int amount) { return amount-policy.discount(amount); }
 }
 static final class WebCheckout extends Checkout {
   WebCheckout() { super(amount->amount/10); }
 }
 public static void main(String[] args) { System.out.println(new WebCheckout().total(100)); }
}
