import java.io.IOException;
public class Main {
 static void importFile(boolean available) throws IOException {
   if(!available) throw new IOException("file unavailable");
 }
 public static void main(String[] args) {
   try { importFile(false); }
   catch(IOException e) { System.out.println(e.getMessage()); }
 }
}
