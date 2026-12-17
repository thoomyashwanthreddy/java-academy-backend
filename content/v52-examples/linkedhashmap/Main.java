import java.util.*;
public class Main {
 public static void main(String[] args) {
   Map<String,Integer> cache=new LinkedHashMap<String,Integer>(4,0.75f,true) {
     protected boolean removeEldestEntry(Map.Entry<String,Integer> e) { return size()>2; }
   };
   cache.put("A",1); cache.put("B",2); cache.get("A"); cache.put("C",3);
   System.out.println(cache.keySet());
 }
}
