-- Curated additional questions and coding exercises; historical question IDs remain unchanged.
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '1a5be89c-dc35-5311-b3f6-0334e25939bc'::uuid,id,3,'What is a class file primarily composed of?','Native OS-specific instructions only','SQL records','Java source comments','Bytecode and metadata',3,'Bytecode and metadata. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'eb684134-81a8-59cf-a5d4-e9cd519b15bb'::uuid,id,4,'Which tool disassembles Java class files?','npm','javap','java -jar only','psql',1,'javap. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '60aa9027-9f97-57fc-b8b4-a5b84ac8e5d5'::uuid,id,5,'What method is a conventional Java class entry point?','private int start()','public void main(int x)','public static void main(String[] args)','public static String run()',2,'public static void main(String[] args). Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '5e01691c-710b-526b-9967-d65f62fbd982'::uuid,id,6,'What does a JDK include?','Development tools and runtime components','Only class files','Only a text editor','Only a database',0,'Development tools and runtime components. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c01ee483-dd31-5785-a12d-1765107e7d3c'::uuid,id,7,'Why may bytecode still be non-portable in practice?','Bytecode always specifies screen size','All source uses SQL','Native dependencies and runtime compatibility','JVMs reject UTF-8',2,'Native dependencies and runtime compatibility. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '61c8d753-f6fe-530a-92d0-817db225e922'::uuid,id,8,'Which stage verifies bytecode validity?','Class loading and linking verification','HTTP caching','SQL transaction rollback','HTML rendering',0,'Class loading and linking verification. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-basics';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '953a7bac-5fc4-5a28-ae3d-b4408b5b432a'::uuid,id,3,'What does 5/2 evaluate to in Java int arithmetic?','Compilation error','3','2','2.5',2,'2. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd6558231-263d-5cc0-a68a-b5f62ad0b599'::uuid,id,4,'Which type stores true or false?','String only','int','char','boolean',3,'boolean. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '96bad0d6-9d48-53e0-88ec-f02d2433e8a9'::uuid,id,5,'What happens when calling a method on null?','Creates an object','Always returns zero','NullPointerException','Compiler always rejects',2,'NullPointerException. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '003f1f50-ae5a-5cd2-8b8c-7d847d127825'::uuid,id,6,'What is the output of 2 + 3 + "x"?','Compilation error','5x','x5','23x',1,'5x. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'ac73180c-6dd0-539b-888e-24c03ddab877'::uuid,id,7,'Which declaration uses a primitive?','String name = "5";','int count = 5;','BigDecimal count = BigDecimal.ONE;','Integer count = 5;',1,'int count = 5;. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '92108611-d91c-57ae-a10d-3c57cbb271a7'::uuid,id,8,'Why can double be problematic for money?','It is always an integer','It cannot hold positive numbers','Binary approximation of decimal fractions','It has infinite accuracy',2,'Binary approximation of decimal fractions. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='java-types';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '7d00b6d6-3620-5d90-866e-1db223c62434'::uuid,id,3,'When is the body of a while loop executed?','While its condition evaluates true','Only after break','Only when false','Exactly once always',0,'While its condition evaluates true. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '00c6fd75-5fbc-5a92-8d7f-99ada0f9d86a'::uuid,id,4,'What does continue do inside a loop?','Exits every loop','Restarts program','Skips remaining current iteration','Exits the method',2,'Skips remaining current iteration. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd53f81c9-4437-5c7d-a444-84e42d22bbe7'::uuid,id,5,'What does break do in the nearest loop?','Exits that loop','Skips one statement only','Increments counter','Returns a value automatically',0,'Exits that loop. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '1d7dbaf1-a8a2-5955-8813-0ed92b476ad5'::uuid,id,6,'What prints for for(int i=0;i<3;i++) System.out.print(i)?','123','012','321','0123',1,'012. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'aeca363c-2311-5af3-8e23-06c74f2d140f'::uuid,id,7,'Which construct selects among discrete matching cases?','try only','switch','import','package',1,'switch. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '4c5494ec-6aed-5fab-b51b-455d6ffdb183'::uuid,id,8,'What can happen when array bounds are exceeded?','Compiler always prevents it','ArrayIndexOutOfBoundsException','Always returns null','Silently resizes array',1,'ArrayIndexOutOfBoundsException. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='control-flow';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd3ad8117-48e6-5513-978e-4ab3afc1e4ee'::uuid,id,3,'Can Java overload methods using only a different return type?','Only static methods','Yes always','Only final methods','No',3,'No. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c600a696-e785-5836-ab68-09e7855e1711'::uuid,id,4,'How are Java arguments passed?','By value, including references','By SQL transaction','By name','By reference always',0,'By value, including references. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'aa8109b2-cca0-50f8-a4f7-1f162ebdc522'::uuid,id,5,'What happens if a method reassigns its reference parameter?','Caller variable points to new object','Caller variable remains unchanged','Object is always deleted','Compiler always rejects',1,'Caller variable remains unchanged. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '1587e7de-f46a-55e2-944a-dc82b600f665'::uuid,id,6,'Why extract a pure calculation into a method?','Eliminate inputs','Force global state','Testability and reuse','Avoid all allocation',2,'Testability and reuse. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'b2e56df4-efaf-57b4-b35f-a8394a684b24'::uuid,id,7,'Which statement returns a result from a non-void method?','return value;','throw value; for any value','break value;','continue value;',0,'return value;. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '23a637ee-49d0-5041-8a8d-5775308814f1'::uuid,id,8,'What prints if a method increments its copied int parameter from 5 to 6 and caller prints original?','Compilation error','5','6','0',1,'5. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='methods';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '9287587a-c916-53df-ba0b-9006f6299719'::uuid,id,3,'What does encapsulation protect?','Network requests','Database passwords automatically','All resources from all callers automatically','Object invariants through controlled access',3,'Object invariants through controlled access. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3786672b-cfba-5204-965c-629787a565b4'::uuid,id,4,'What allows a superclass reference to dispatch to an overridden instance method?','Static import','Casting primitives','Runtime polymorphism','Method overloading alone',2,'Runtime polymorphism. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '5fd07f7d-1bdd-5c08-8b10-b5af7c24a738'::uuid,id,5,'Can an interface declare behavior contracts implemented by multiple classes?','Yes','Only records','No','Only final classes',0,'Yes. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '53b8ff56-2269-56e6-a211-697f75165464'::uuid,id,6,'Why favor composition for interchangeable collaborators?','Disable unit tests','Remove every interface','Force inheritance hierarchies','Separate responsibilities and behavior',3,'Separate responsibilities and behavior. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '0e336f8d-e59b-54aa-a4f8-d25f6f427ee8'::uuid,id,7,'What does private access primarily restrict?','Object allocation','Method arguments','Network permission','Member accessibility to the declaring class context',3,'Member accessibility to the declaring class context. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3d89b4c4-0233-50b7-a9c4-80ad657ccb52'::uuid,id,8,'What is a common substitution principle goal?','Always cast to Object','Subtype honors base contract','Every subtype overrides every field','Use only static methods',1,'Subtype honors base contract. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='oop';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '0e26b44f-b7d0-5847-a8bd-6e9790ee2e35'::uuid,id,3,'Which block is used for cleanup regardless of normal or exceptional exit in ordinary execution?','switch','synchronized only','catch only','finally',3,'finally. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '88511067-f8b7-5118-a3a8-7486218d79f8'::uuid,id,4,'What is a checked exception generally required to be?','Caught or declared','Printed automatically','Ignored','Converted to null always',0,'Caught or declared. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'bfdadadb-a680-58fb-8ff0-d15e83434c8a'::uuid,id,5,'Why preserve the cause when wrapping an exception?','Change return type','Avoid stack traces everywhere','Retain diagnostic context','Hide all failures',2,'Retain diagnostic context. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '88feac26-1492-56f1-8e2d-5f27cdd68be9'::uuid,id,6,'Which statement signals an exception?','import IllegalArgumentException;','throw new IllegalArgumentException();','return new IllegalArgumentException();','break new IllegalArgumentException();',1,'throw new IllegalArgumentException();. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a23b431e-6552-5655-b2a8-43081c3d34d2'::uuid,id,7,'What does try-with-resources close?','Every object in heap','Every open network request globally','All JVM threads','AutoCloseable resources',3,'AutoCloseable resources. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd3e6c2c4-33a1-5123-810e-9ca41f36ae11'::uuid,id,8,'Why avoid catch(Exception e) with empty body?','It prevents compilation always','It hides failures','It closes all database connections','It shuts down JVM',1,'It hides failures. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='exceptions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '80f67fcb-f65d-5857-a8c0-0e018a7bd50a'::uuid,id,3,'Which Java API represents a filesystem path?','BigDecimal','Path','StringBuilder','HashMap',1,'Path. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c3b3884a-71a5-542a-a641-77543aa63a9e'::uuid,id,4,'What should close a streaming file read?','A CSS event','An SQL commit','Try-with-resources','Garbage collection immediately',2,'Try-with-resources. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'acd45bc6-5183-5081-9b51-08560a31db72'::uuid,id,5,'Why specify a charset for text?','Avoid platform-dependent decoding','Prevent all IO exceptions','Encrypt data','Change file ownership',0,'Avoid platform-dependent decoding. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '50e920fc-6bf9-5aea-a84e-72be02907bcd'::uuid,id,6,'Which tool reads small file text conveniently?','List.of','Files.readString','Integer.parseInt','Thread.sleep',1,'Files.readString. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '5d32f70b-ce7d-5b2f-bd43-2aded4ad68fe'::uuid,id,7,'Why avoid reading huge files entirely into memory?','Files cannot hold large text','Memory pressure','It is always faster to load all','JVM has no streams',1,'Memory pressure. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '7c80faf7-6b61-5e0a-94e2-84d1c488978e'::uuid,id,8,'Which exception often signals filesystem failure?','ArithmeticException','ClassCastException only','IOException','NumberFormatException',2,'IOException. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='file-io';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3ea2c4a3-3002-5d3c-aab2-d03a748255ae'::uuid,id,3,'What does "a".equals(new String("a")) evaluate to?','false','null','Compilation error','true',3,'true. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3a669ccb-0854-5dff-8ea1-f917d2481ecf'::uuid,id,4,'What does == compare for two String reference variables?','Reference identity','String length','Text content always','Hash table size',0,'Reference identity. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'b2ad58e8-42b5-5c82-a6c7-f03a61d6ca8a'::uuid,id,5,'What is StringBuilder useful for?','Building mutable text efficiently','Encrypting passwords','Thread-safe synchronization always','Parsing SQL automatically',0,'Building mutable text efficiently. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3aaefaf6-b8c6-558d-bf64-34bdd9c93edb'::uuid,id,6,'What does "abc".substring(1) return?','a','abc','bc','ab',2,'bc. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '245df6c8-1a5a-5a2f-99f5-b4c55da14dd0'::uuid,id,7,'What is the result of "Java".length()?','0','5','4','3',2,'4. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '02bceee9-54f6-5bc7-9013-cf2aeb07d01f'::uuid,id,8,'What happens to a String when calling toUpperCase()?','A result is returned; original remains unchanged','It always throws','It becomes null','Original mutates',0,'A result is returned; original remains unchanged. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='strings';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '0216d463-d335-5e1b-a0fe-4f3f2e2cd7bf'::uuid,id,3,'Which collection maps keys to values?','Set','List only','Map','Queue only',2,'Map. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c2912b57-1331-583d-a578-8e81f8cb018a'::uuid,id,4,'Which collection prevents duplicate elements by equality?','Set','LinkedList','ArrayList','Array',0,'Set. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '7a641859-a1b5-5f7d-88ee-94043482697a'::uuid,id,5,'What should equal HashMap keys have?','Same reference always','Same hashCode','Same toString always','Different hashCode',1,'Same hashCode. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '158bf5f3-d49d-5ae2-9fe9-f54148a07633'::uuid,id,6,'Why avoid mutating fields used by a map key''s hashCode?','Maps reject all mutable types at compile time','It creates duplicate arrays always','Lookup may fail after mutation','It clears the entire JVM',2,'Lookup may fail after mutation. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a2d67726-d4c1-5fb5-a8f3-fe048c857f88'::uuid,id,7,'What is the typical goal of a LinkedHashMap?','No keys','Predictable iteration order','Sorted keys always','Automatic locking',1,'Predictable iteration order. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '043f4707-ae8c-5755-a286-b397c8cf1a11'::uuid,id,8,'What does new HashSet<>(List.of(1,1,2)).size() return?','3','1','2','0',2,'2. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='collections';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '397172f7-a055-57e0-86cb-303523737961'::uuid,id,3,'What does List<String> help enforce?','Compile-time element type constraints','Thread safety','Sorted order','Always non-null elements',0,'Compile-time element type constraints. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '4ee63825-1c15-5ac0-a949-fdf86d2e3382'::uuid,id,4,'What does an enum represent?','A mutable String','A fixed set of named constants','An unlimited integer sequence only','A database table by itself',1,'A fixed set of named constants. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '942cb1ba-d215-50f9-8f3a-bd8d68608a71'::uuid,id,5,'Why use a record for a simple data carrier?','All nested objects become deeply immutable','It supports arbitrary mutable instance fields','Concise constructor/accessors/value semantics','It replaces all services',2,'Concise constructor/accessors/value semantics. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '879fef13-74c6-5f41-869d-02d7ac9f0d9e'::uuid,id,6,'What does ? extends Number allow for a List reference?','Always modifying the list','Reading values as Number','Adding String','Adding arbitrary Number safely',1,'Reading values as Number. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '842384e6-ff7b-523b-9644-f3ff8c674b0b'::uuid,id,7,'What is generic type erasure broadly?','All source is deleted','Most type parameters are erased in runtime representation','Generics fail at runtime always','All objects are strings',1,'Most type parameters are erased in runtime representation. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '4fa32fc3-8066-568a-8bfe-4638133290be'::uuid,id,8,'Which record accessor convention is typical for component name?','fetch_name()','name()','setName()','getName() only',1,'name(). Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '19f3a939-f812-55b1-b98d-d17c7d2a1faa'::uuid,id,3,'What is dependency injection?','SQL injection','A network request','Dependencies supplied rather than constructed internally','A browser hook',2,'Dependencies supplied rather than constructed internally. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'f77d1a3c-1e2e-5811-93ae-d5c0ddb4e262'::uuid,id,4,'What creates Spring-managed objects?','javac only','PostgreSQL only','React','Application context',3,'Application context. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd248a7f8-a4c2-532c-ad75-9aa6ff8f5c11'::uuid,id,5,'Why depend on an interface when implementations vary?','Avoid every method','Replace implementation without changing consumer contract','Store secrets','Force network calls',1,'Replace implementation without changing consumer contract. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd735a271-aed2-5810-aac9-6f156bcb3221'::uuid,id,6,'What is component scanning for?','Scan all DB rows','Discover candidate managed components','Compile SQL','Browser rendering',1,'Discover candidate managed components. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '2962a100-808a-502e-94f2-d393fea023fb'::uuid,id,7,'What does Boot auto-configuration use?','Every dependency regardless of conditions','Classpath conditions and configuration','Random bean creation','Only static HTML',1,'Classpath conditions and configuration. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'f30c8103-673f-5a2f-8baf-25df8939554a'::uuid,id,8,'What should a service unit test often use?','A public database','Explicit collaborators or test doubles','Production credentials','A browser-only check',1,'Explicit collaborators or test doubles. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='spring-di';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '2b3ab55b-ff1c-5e34-8d35-02ecedd63267'::uuid,id,3,'What method normally retrieves a resource?','DELETE','TRACE for every API','GET','POST',2,'GET. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '8877e01e-c22b-5404-b1aa-fb199fdb471a'::uuid,id,4,'Which status means successful response with no body?','204','201','500','401',0,'204. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '434f14c6-755a-5e18-b292-ffef0c891828'::uuid,id,5,'What describes request body representation?','Content-Type','Origin','Host','Location',0,'Content-Type. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a623bfa5-a67a-5b17-b4d1-01c4f825450e'::uuid,id,6,'Which status generally means not found?','404','304','201','200',0,'404. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'ff43a52f-090b-5e38-ad7b-4d9adacd52d0'::uuid,id,7,'What makes a REST contract predictable?','Always HTTP 200','Unspecified fields','Changing paths daily','Documented methods statuses and schemas',3,'Documented methods statuses and schemas. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '58577f59-36d4-5704-8c93-f22b93507078'::uuid,id,8,'What is a safe HTTP method intended to do?','Create credentials','Always update records','Delete all resources','Read without requesting state mutation',3,'Read without requesting state mutation. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='http-rest';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '8363a31f-8026-525e-a28c-613c514b22fa'::uuid,id,3,'What state describes an entity attached to the context?','Always removed','Always transient','Detached only','Managed',3,'Managed. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c0efb403-daa5-57cd-8b61-3aebf277c30f'::uuid,id,4,'What is dirty checking?','Validate password','Detect changes to managed entity state','Check HTML syntax','Measure HTTP latency',1,'Detect changes to managed entity state. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'e83153da-170c-5244-a9f3-cd19e0a4959e'::uuid,id,5,'What does rollback do?','Disable JPA','Create new table always','Undo transaction changes','Commit pending work',2,'Undo transaction changes. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '7766bd56-88ff-5d0e-acdf-54fcc0ba3a59'::uuid,id,6,'What annotation defines a JPA entity?','Bean only','RestController','Service','Entity',3,'Entity. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a0d93729-a6d8-5f3a-b3f4-5319826b34f5'::uuid,id,7,'What is a detached entity?','Never has an ID','An entity not managed by current context','A JDBC driver','Always deleted',1,'An entity not managed by current context. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '42713874-2dfe-54d2-b9fe-26ac537802d9'::uuid,id,8,'Why avoid transactions that span long external calls?','Resource contention and long lock durations','They remove entity IDs','They cannot return JSON','They cannot compile',0,'Resource contention and long lock durations. Review the lesson and test the behavior with a small example.' FROM lessons WHERE slug='jpa-transactions';
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT 'b7c0177e-87b3-5325-872a-a2adfa9c3bc0'::uuid,id,'Print a greeting','Read a whole name line; print Hello, NAME! exactly.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  String name = scanner.nextLine(); // TODO print greeting
 }
}' FROM lessons WHERE slug='java-basics';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('b7c0177e-87b3-5325-872a-a2adfa9c3bc0',1,'Ada','Hello, Ada!',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('b7c0177e-87b3-5325-872a-a2adfa9c3bc0',2,'Java Academy','Hello, Java Academy!',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('b7c0177e-87b3-5325-872a-a2adfa9c3bc0',3,'Yash','Hello, Yash!',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '013f63c4-f680-5d68-a290-8637edb9219d'::uuid,id,'Exact total cents','Read integer price cents and quantity. Print their product as a long; inputs may exceed int range when multiplied.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  long price = scanner.nextLong(); long quantity = scanner.nextLong(); // TODO print total
 }
}' FROM lessons WHERE slug='java-types';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('013f63c4-f680-5d68-a290-8637edb9219d',1,'125 3','375',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('013f63c4-f680-5d68-a290-8637edb9219d',2,'50000 100000','5000000000',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('013f63c4-f680-5d68-a290-8637edb9219d',3,'0 999','0',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '52000ff3-2387-5eb6-bf4f-293ace5b4e86'::uuid,id,'Count even values','Read n followed by n integers. Print the number of even integers.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int n = scanner.nextInt(); // TODO read values and count even integers
 }
}' FROM lessons WHERE slug='control-flow';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('52000ff3-2387-5eb6-bf4f-293ace5b4e86',1,'5 1 2 3 4 6','3',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('52000ff3-2387-5eb6-bf4f-293ace5b4e86',2,'3 -2 -3 0','2',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('52000ff3-2387-5eb6-bf4f-293ace5b4e86',3,'0','0',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT 'afa58e6c-5d61-5199-9332-d8042649dfcf'::uuid,id,'Clamp a number','Read x, low, high (low <= high). Print x clamped to the inclusive range. Implement a method.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int x=scanner.nextInt(), low=scanner.nextInt(), high=scanner.nextInt(); // TODO print clamp
 }
}' FROM lessons WHERE slug='methods';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('afa58e6c-5d61-5199-9332-d8042649dfcf',1,'9 1 5','5',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('afa58e6c-5d61-5199-9332-d8042649dfcf',2,'-5 0 9','0',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('afa58e6c-5d61-5199-9332-d8042649dfcf',3,'4 1 8','4',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '5ed4a9e9-46ea-5ea9-a33e-c3128c2bea6a'::uuid,id,'Compute invoice total','Read quantity and unit cents. Use a record or class representing an invoice, then print total.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int qty=scanner.nextInt(), cents=scanner.nextInt(); // TODO create object and print total
 }
}' FROM lessons WHERE slug='oop';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('5ed4a9e9-46ea-5ea9-a33e-c3128c2bea6a',1,'3 50','150',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('5ed4a9e9-46ea-5ea9-a33e-c3128c2bea6a',2,'0 300','0',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('5ed4a9e9-46ea-5ea9-a33e-c3128c2bea6a',3,'10 999','9990',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT 'fce7a9f1-9c1f-589d-bd7f-9ff1a4dc7d44'::uuid,id,'Safe integer parsing','Read a line. Print its int value or INVALID if Integer.parseInt throws NumberFormatException.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  String raw=scanner.nextLine(); // TODO parse and handle failure
 }
}' FROM lessons WHERE slug='exceptions';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('fce7a9f1-9c1f-589d-bd7f-9ff1a4dc7d44',1,'42','42',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('fce7a9f1-9c1f-589d-bd7f-9ff1a4dc7d44',2,'not-a-number','INVALID',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('fce7a9f1-9c1f-589d-bd7f-9ff1a4dc7d44',3,'2147483648','INVALID',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '91ec30c2-190f-5c75-8a95-d3f6d8c727aa'::uuid,id,'Normalize title','Read a line. Print it after stripping leading/trailing whitespace and converting to uppercase with Locale.ROOT.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  String text=scanner.nextLine(); // TODO normalize
 }
}' FROM lessons WHERE slug='strings';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('91ec30c2-190f-5c75-8a95-d3f6d8c727aa',1,'  Java  ','JAVA',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('91ec30c2-190f-5c75-8a95-d3f6d8c727aa',2,' hello world ','HELLO WORLD',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('91ec30c2-190f-5c75-8a95-d3f6d8c727aa',3,'  x ','X',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '9e148920-240f-506c-8282-7955cb59cea4'::uuid,id,'Distinct words','Read n then n whitespace-separated case-sensitive words. Print distinct count.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int n=scanner.nextInt(); // TODO use Set
 }
}' FROM lessons WHERE slug='collections';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('9e148920-240f-506c-8282-7955cb59cea4',1,'5 a b a c b','3',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('9e148920-240f-506c-8282-7955cb59cea4',2,'0','0',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('9e148920-240f-506c-8282-7955cb59cea4',3,'3 a A a','2',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '084cd0ad-53ae-5455-b543-bed2dcaaee60'::uuid,id,'Sum generic list','Read n followed by n ints; store in List<Integer> and print sum as long.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int n=scanner.nextInt(); // TODO use List<Integer> and sum
 }
}' FROM lessons WHERE slug='generics-enums-records';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('084cd0ad-53ae-5455-b543-bed2dcaaee60',1,'3 1 2 3','6',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('084cd0ad-53ae-5455-b543-bed2dcaaee60',2,'0','0',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('084cd0ad-53ae-5455-b543-bed2dcaaee60',3,'2 2147483647 2147483647','4294967294',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '99c755cf-ceab-593b-8094-d9adf0df6e96'::uuid,id,'Validate timeout','Read integer seconds. Print VALID if between 1 and 60 inclusive, else INVALID. Java-only model of config validation.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int seconds=scanner.nextInt(); // TODO validate range
 }
}' FROM lessons WHERE slug='spring-configuration';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('99c755cf-ceab-593b-8094-d9adf0df6e96',1,'15','VALID',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('99c755cf-ceab-593b-8094-d9adf0df6e96',2,'0','INVALID',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('99c755cf-ceab-593b-8094-d9adf0df6e96',3,'61','INVALID',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '3a291874-7e96-55f3-b5b6-2bda2543b0dd'::uuid,id,'Validate quantity','Read a quantity. Print OK for 1–100 inclusive, otherwise INVALID.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int quantity=scanner.nextInt(); // TODO check constraint
 }
}' FROM lessons WHERE slug='spring-validation-errors';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('3a291874-7e96-55f3-b5b6-2bda2543b0dd',1,'5','OK',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('3a291874-7e96-55f3-b5b6-2bda2543b0dd',2,'-1','INVALID',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('3a291874-7e96-55f3-b5b6-2bda2543b0dd',3,'100','OK',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT 'd4054491-c809-5d7e-af8b-104da7886cef'::uuid,id,'Ownership check','Read owner and principal tokens. Print ALLOW if equal, DENY otherwise.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  String owner=scanner.next(), principal=scanner.next(); // TODO authorize
 }
}' FROM lessons WHERE slug='spring-security';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('d4054491-c809-5d7e-af8b-104da7886cef',1,'alice bob','DENY',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('d4054491-c809-5d7e-af8b-104da7886cef',2,'alice alice','ALLOW',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('d4054491-c809-5d7e-af8b-104da7886cef',3,'A a','DENY',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '54d81c98-9bcd-5787-bb98-02dc33f42f18'::uuid,id,'Bound page size','Read requested size. Print it clamped between 1 and 100.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int size=scanner.nextInt(); // TODO clamp
 }
}' FROM lessons WHERE slug='rest-pagination';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54d81c98-9bcd-5787-bb98-02dc33f42f18',1,'25','25',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54d81c98-9bcd-5787-bb98-02dc33f42f18',2,'1000','100',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54d81c98-9bcd-5787-bb98-02dc33f42f18',3,'0','1',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '6da66fcd-3687-5fd4-a9d9-64a1481b82f8'::uuid,id,'Deduplicate keys','Read n then n tokens representing request keys. Print number of unique keys (one caller).','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  int n=scanner.nextInt(); // TODO deduplicate
 }
}' FROM lessons WHERE slug='rest-idempotency';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('6da66fcd-3687-5fd4-a9d9-64a1481b82f8',1,'4 a a b a','2',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('6da66fcd-3687-5fd4-a9d9-64a1481b82f8',2,'0','0',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('6da66fcd-3687-5fd4-a9d9-64a1481b82f8',3,'4 a b c d','4',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '7ca4a305-340a-5d34-b158-fb0c55e0690c'::uuid,id,'Conditional response','Read requested and current ETag. Print 304 if equal, otherwise 200.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  String request=scanner.next(), current=scanner.next(); // TODO choose status
 }
}' FROM lessons WHERE slug='rest-caching';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('7ca4a305-340a-5d34-b158-fb0c55e0690c',1,'v1 v1','304',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('7ca4a305-340a-5d34-b158-fb0c55e0690c',2,'v1 v2','200',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('7ca4a305-340a-5d34-b158-fb0c55e0690c',3,'v2 v1','200',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '54f61a55-c68f-5f1e-982c-51c35cc77f5a'::uuid,id,'Version check','Read observed and current version. Print CONFLICT if they differ, otherwise SAVE.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  long observed=scanner.nextLong(), current=scanner.nextLong(); // TODO version check
 }
}' FROM lessons WHERE slug='jpa-locking';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54f61a55-c68f-5f1e-982c-51c35cc77f5a',1,'2 3','CONFLICT',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54f61a55-c68f-5f1e-982c-51c35cc77f5a',2,'7 7','SAVE',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('54f61a55-c68f-5f1e-982c-51c35cc77f5a',3,'5 4','CONFLICT',false);
INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT '26ac8790-060b-5108-9193-985be5d93898'::uuid,id,'Batch count','Read nonnegative record count and positive batch size. Print number of batches rounded up.','import java.util.*;
public class Main {
 public static void main(String[] args) {
  Scanner scanner=new Scanner(System.in);
  long records=scanner.nextLong(), batch=scanner.nextLong(); // TODO calculate batches
 }
}' FROM lessons WHERE slug='jpa-performance-migrations';
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('26ac8790-060b-5108-9193-985be5d93898',1,'100 25','4',true);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('26ac8790-060b-5108-9193-985be5d93898',2,'101 25','5',false);
INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ('26ac8790-060b-5108-9193-985be5d93898',3,'0 5','0',false);
