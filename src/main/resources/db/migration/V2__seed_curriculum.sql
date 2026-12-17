INSERT INTO modules (id, slug, title, description, sort_order, level, accent) VALUES
('10000000-0000-0000-0000-000000000001', 'core-java', 'Core Java', 'Language fundamentals, object-oriented design and core collections.', 1, 'FOUNDATION', '#f97316'),
('10000000-0000-0000-0000-000000000002', 'modern-java', 'Modern Java Features', 'Functional style, modern language constructs and APIs.', 2, 'INTERMEDIATE', '#14b8a6'),
('10000000-0000-0000-0000-000000000003', 'concurrency', 'Multithreading & Concurrency', 'Thread safety, coordination and virtual threads.', 3, 'ADVANCED', '#a78bfa'),
('10000000-0000-0000-0000-000000000004', 'spring-boot', 'Spring Boot & Ecosystem', 'Dependency injection, configuration and web applications.', 4, 'INTERMEDIATE', '#22c55e'),
('10000000-0000-0000-0000-000000000005', 'rest-apis', 'REST APIs & Web Services', 'HTTP semantics, error contracts and API design.', 5, 'INTERMEDIATE', '#38bdf8'),
('10000000-0000-0000-0000-000000000006', 'hibernate-jpa', 'Hibernate & JPA', 'Persistence, associations and transactions.', 6, 'INTERMEDIATE', '#eab308'),
('10000000-0000-0000-0000-000000000007', 'database-sql', 'Database & SQL', 'Relational models, queries, indexes and transactions.', 7, 'INTERMEDIATE', '#2dd4bf'),
('10000000-0000-0000-0000-000000000008', 'messaging', 'Messaging & Streaming', 'Events, consumer groups and delivery semantics.', 8, 'ADVANCED', '#c084fc'),
('10000000-0000-0000-0000-000000000009', 'build-ci-cd', 'Build Tools & CI/CD', 'Reproducible builds, tests and delivery.', 9, 'INTERMEDIATE', '#60a5fa'),
('10000000-0000-0000-0000-000000000010', 'containers', 'Containers & Orchestration', 'Images, runtime isolation and orchestration.', 10, 'ADVANCED', '#06b6d4'),
('10000000-0000-0000-0000-000000000011', 'cloud-aws', 'Cloud (AWS)', 'Cloud services, security and operational trade-offs.', 11, 'ADVANCED', '#fb7185'),
('10000000-0000-0000-0000-000000000012', 'design-system', 'Design Patterns & System Design', 'Maintainable patterns, boundaries and scalable systems.', 12, 'ADVANCED', '#f472b6'),
('10000000-0000-0000-0000-000000000013', 'testing-observability', 'Testing, Monitoring & Logging', 'Automated verification and production observability.', 13, 'ALL LEVELS', '#818cf8');
INSERT INTO lessons (id, module_id, slug, title, summary, sort_order, difficulty, estimated_minutes, lesson_group, content_markdown, advanced, code_example, expected_output, practice, interview_question, interview_answer, visualizer) VALUES
('20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'java-basics', 'Java basics & JVM', 'Understand how Java source becomes a running application.', 1, 'BEGINNER', 25, 'Basics', '## Learning outcomes
- Distinguish the JDK, JVM and standard library.
- Compile and run a Java program.
- Read the entry point and explain platform portability.

## From source to execution
Write Main.java, compile it with javac Main.java, then launch java Main. The compiler creates bytecode; a compatible JVM loads, verifies and executes it. The JDK supplies the compiler, launcher and runtime tools. Modern JDKs include runtime components; a standalone JRE is not a separate installation requirement for typical development.

## Real-world connection
A Spring Boot application also has a main method. Its launcher starts the application context, creates configured services and starts the embedded server.

## Common mistakes
- Confusing the JVM with the JDK.
- Running a class with the .class suffix in the class name.
- Assuming all native libraries are portable merely because Java bytecode is portable.', 'Class loading, linking and initialization are distinct stages. Hot paths may be compiled into machine instructions by a JIT; this timing is an implementation detail. Inspect bytecode with javap -c Main. The JVM specification defines behavior, not a required memory layout or particular JIT.', 'public class Main {
    public static void main(String[] args) {
        System.out.println("Hello, Java Academy!");
    }
}', 'Hello, Java Academy!', 'Change the greeting, compile and run it. Then run javap -c Main and find the invocation of println.', 'Why is Java described as platform independent?', 'Its compiled bytecode targets a compatible JVM rather than one operating system; runtime environment and native dependencies still matter.', 'jvm'),
('20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'java-types', 'Types, variables & memory', 'Work with primitives, references, conversions and exact decimal values.', 2, 'BEGINNER', 30, 'Types', '## Learning outcomes
- Choose among eight primitive types and reference types.
- Understand scope, initialization and numeric conversions.
- Avoid incorrect monetary calculations.

## Values and references
Primitive variables contain primitive values; reference variables contain references to objects or null. Local variables must be definitely assigned before being read. Fields receive default values. Java is statically typed, including local variables declared with var.

## Numeric conversion
Widening conversions are usually implicit; some integer-to-floating point conversions can lose precision. Narrowing conversions require a cast and may truncate or wrap without checking range. Integer division discards the fractional part.

## Production context
Use BigDecimal created from decimal text for exact money arithmetic and specify rounding rules when necessary. Do not compare wrapper identities with == when you need value equality.', 'An object reference is itself a value. Java does not promise that all primitives live on the stack or objects in physical heap memory: optimization can eliminate allocations. Autoboxing adds potential null-unboxing failures and allocation overhead.', 'import java.math.BigDecimal;
public class Main {
    public static void main(String[] args) {
        int quantity = 3;
        var price = new BigDecimal("49.95");
        System.out.println(price.multiply(BigDecimal.valueOf(quantity)));
        System.out.println((int) 7.9);
    }
}', '149.85
7', 'Create an order with a quantity and decimal unit price; predict the output of integer division and compare it with decimal arithmetic.', 'Is var dynamically typed?', 'No. Its local variable type is inferred at compile time and remains fixed.', 'jvm'),
('20000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000001', 'control-flow', 'Control flow & loops', 'Express business decisions and repetition clearly.', 3, 'BEGINNER', 30, 'Control flow', '## Learning outcomes
- Choose if/else, switch, for, while and enhanced for.
- Trace loop boundaries and terminating conditions.

## Conditions and iteration
Use if statements for ranges and compound rules. Switch expressions are useful when branching by a known value. A for loop keeps initialization, condition and update together. Enhanced for is ideal for reading an array or Iterable. A while loop suits repetition governed by a changing condition.

## Engineering approach
Prefer early guard clauses to deeply nested conditionals. Use clear loop boundaries: an array of length n has indexes 0 through n−1. Avoid structural modifications to collections during enhanced-for iteration.

## Common mistake
An off-by-one condition such as i <= array.length accesses one invalid index.', 'Short-circuit operators && and || skip evaluation when the result is already known. Switch expressions must be exhaustive; testing empty collections, boundaries and exceptional inputs is part of good control-flow design.', 'public class Main {
    public static void main(String[] args) {
        int passed = 0;
        for (int score : new int[]{72,91,64,88,95}) {
            if (score < 70) continue;
            passed++;
        }
        System.out.println(passed);
    }
}', '4', 'Count orders above a given threshold, then test an empty array and values exactly at the threshold.', 'What is short-circuit evaluation?', '&& stops when its left operand is false; || stops when its left operand is true.', 'trace'),
('20000000-0000-0000-0000-000000000004', '10000000-0000-0000-0000-000000000001', 'methods', 'Methods & value semantics', 'Declare, overload and compose reusable methods.', 4, 'BEGINNER', 30, 'Methods', '## Learning outcomes
- Declare parameters, return values and overloaded methods.
- Explain Java pass-by-value.
- Separate business logic into cohesive functions.

## Method design
A method groups related behavior. Use clear names, explicit inputs and a return type appropriate to the contract. Overloads must differ by parameter signatures, not simply return type.

## Passing objects
Java passes argument values by value. A method receiving an object reference may mutate that object, but reassigning the parameter does not reassign the caller''s variable.

## Production context
Keep validation separate from persistence and formatting. Small cohesive methods are easier to unit test.', 'Overload resolution occurs at compile time using declared types and applicable conversions. Overriding uses runtime dispatch. Varargs, boxing and widening can affect overload selection; avoid ambiguous signatures.', 'public class Main {
    static int add(int a,int b) { return a+b; }
    static void reassign(int x) { x=99; }
    public static void main(String[] args) {
        int n=5;
        reassign(n);
        System.out.println(add(n,3));
    }
}', '8', 'Write overloaded calculate methods and predict how reassigning a primitive and a reference affects the caller.', 'Is Java pass-by-reference?', 'No. Both primitive values and reference values are copied into parameters.', 'trace'),
('20000000-0000-0000-0000-000000000005', '10000000-0000-0000-0000-000000000001', 'oop', 'Object-oriented programming', 'Model state and behavior with classes, interfaces and composition.', 5, 'BEGINNER', 45, 'OOP', '## Learning outcomes
- Apply encapsulation, abstraction, inheritance and polymorphism.
- Prefer composition when modeling collaborations.
- Use interfaces to separate contracts from implementations.

## Encapsulation and abstraction
A class owns state and protects invariants through meaningful methods. Abstraction lets callers depend on a contract without knowing every detail. An interface describes a capability; implementations may provide different behavior.

## Inheritance and polymorphism
Inheritance creates a subtype; use it only when substitutability holds. Runtime dispatch selects an overridden instance method based on the actual object. Composition lets objects delegate behavior instead of depending on deep inheritance trees.

## Real-world example
A payment service can accept a PaymentMethod interface. Changing from a card implementation to a wallet implementation need not change checkout logic.

## Common mistakes
Public mutable fields, inheritance merely for code reuse, and leaking concrete implementation details across boundaries.', 'Liskov substitutability is a design property, not just a compiler check. Interface-based design helps replace dependencies in tests. Static methods are hidden, not overridden; overloaded methods resolve statically.', 'public class Main {
    interface PaymentMethod { String pay(int cents); }
    static class Card implements PaymentMethod {
        public String pay(int cents) { return "Card: "+cents; }
    }
    static class Wallet implements PaymentMethod {
        public String pay(int cents) { return "Wallet: "+cents; }
    }
    public static void main(String[] args) {
        PaymentMethod method = new Card();
        System.out.println(method.pay(2500));
    }
}', 'Card: 2500', 'Add a Wallet payment implementation, then change the selected implementation without changing the contract.', 'What is runtime polymorphism?', 'Calling an overridden instance method via a parent/interface reference dispatches to the actual object''s implementation.', 'oop'),
('20000000-0000-0000-0000-000000000006', '10000000-0000-0000-0000-000000000001', 'exceptions', 'Exceptions & failure handling', 'Model error paths without hiding the root cause.', 6, 'BEGINNER', 30, 'Exceptions', '## Learning outcomes
- Distinguish checked and unchecked exceptions.
- Handle failures where meaningful recovery or translation is possible.
- Preserve exception causes.

## Failure paths
Use try around an operation that may fail; catch specific recoverable failures. Checked exceptions must be caught or declared, while RuntimeException subclasses do not impose that compile-time rule. Use try-with-resources for AutoCloseable resources.

## Backend design
Validate input at the boundary. Translate domain failures into meaningful API errors without exposing internal stack traces. Preserve an original cause when wrapping exceptions. Avoid blanket catches that return success after failure.', 'Try-with-resources tracks suppressed exceptions when closing also fails. Transaction rollback rules depend on the framework and configuration; a caught exception can prevent an expected rollback. Distinguish retryable from permanent failures.', 'public class Main {
    static int quantity(String text) {
        try { return Integer.parseInt(text); }
        catch (NumberFormatException e) { throw new IllegalArgumentException("Invalid quantity",e); }
    }
    public static void main(String[] args) {
        try { quantity("oops"); }
        catch (IllegalArgumentException e) { System.out.println(e.getMessage()); }
    }
}', 'Invalid quantity', 'Handle malformed input separately from a numeric quantity outside the allowable range.', 'What is the difference between throw and throws?', 'throw raises an exception; throws declares possible propagated exception types.', 'trace'),
('20000000-0000-0000-0000-000000000007', '10000000-0000-0000-0000-000000000001', 'file-io', 'File I/O & resources', 'Use Path and Files with deliberate cleanup.', 7, 'INTERMEDIATE', 30, 'File I/O', '## Learning outcomes
- Read and write text with java.nio.file.
- Resolve paths and manage resources safely.

## Working with files
Path represents a filesystem path. Files supports reading, writing, moving and listing. readString is convenient for bounded small files; use buffered streams for large inputs. Explicitly choose encoding when the source may differ from UTF-8.

## Resource lifetime
Close handles using try-with-resources. Relative paths depend on the working directory. In servers, validate user-supplied paths against the allowed directory, handle symbolic links according to your security model and limit upload sizes.

## Production connection
File handling appears in upload processing, batch jobs and log pipelines.', 'Streaming avoids loading arbitrarily large files into memory. Atomic move semantics depend on the filesystem. Check platform behavior before assuming a move is atomic; cleanup must not mask the primary failure.', 'import java.nio.file.*;
public class Main {
    public static void main(String[] args) throws Exception {
        Path p=Files.createTempFile("academy-",".txt");
        try { Files.writeString(p,"Java I/O"); System.out.println(Files.readString(p)); }
        finally { Files.deleteIfExists(p); }
    }
}', 'Java I/O', 'Read a small note and handle missing files. Explain when streaming would be better.', 'Why use try-with-resources?', 'It closes AutoCloseable resources reliably and preserves suppressed exceptions.', 'trace'),
('20000000-0000-0000-0000-000000000008', '10000000-0000-0000-0000-000000000001', 'strings', 'Strings & text processing', 'Understand immutability, equality and efficient string building.', 8, 'BEGINNER', 30, 'Strings', '## Learning outcomes
- Compare string content with equals.
- Explain immutability and the string pool.
- Select StringBuilder for repeated appends.

## Identity and content
String is immutable. Methods return new values instead of changing existing content. Reference == compares object identity; equals compares character content. String literals may be interned. Never rely on interned identity for content comparisons.

## Building text efficiently
Use simple + for small expressions; StringBuilder is suitable for repeated appends. Use String.join for delimiter-separated collections. For user-facing normalization consider locale and Unicode rules.

## Common mistakes
Using == for content equality, assuming trim and strip cover identical whitespace, or repeatedly concatenating large strings inside a loop.', 'String implements a UTF-16 code-unit model for indexing; some Unicode code points need surrogate pairs. length() counts code units, not grapheme clusters. Hash codes remain stable because string content is immutable.', 'public class Main {
    public static void main(String[] args) {
        String a=new String("Java"); String b="Java";
        System.out.println(a==b);
        System.out.println(a.equals(b));
        System.out.println(new StringBuilder().append("Java").append(" Academy"));
    }
}', 'false
true
Java Academy', 'Normalize tags by stripping whitespace and skipping empty entries; join the results.', 'Why is String immutable?', 'It supports safe sharing and stable content-based behavior; repeated construction can use StringBuilder.', 'jvm'),
('20000000-0000-0000-0000-000000000009', '10000000-0000-0000-0000-000000000001', 'collections', 'Collections & HashMap internals', 'Select collections based on access, ordering and identity requirements.', 9, 'INTERMEDIATE', 50, 'Collections', '## Learning outcomes
- Compare List, Set, Map and Queue.
- Choose collection implementations based on requirements.
- Explain hashing, collisions and equality contracts.

## Interfaces
List preserves positional order and permits duplicates. Set represents uniqueness. Map associates keys with values. Queue models waiting work. Program against the interface when possible.

## Implementations and trade-offs
ArrayList is a strong default for iteration and indexed access. HashSet and HashMap are useful for membership and lookup without a guaranteed iteration order. LinkedHashMap preserves insertion order by default; TreeMap orders keys. ArrayDeque is a useful general-purpose deque.

## Hashing
Hash-based collections locate candidate keys through hash-derived buckets and use equals to resolve matches. Equal keys must have equal hash codes. Collisions are valid. Avoid changing equality-defining fields while keys are stored.

## Production context
Count frequencies with Map.merge, deduplicate IDs with a Set and preserve API output order only when explicitly required.', 'Good hash distribution makes ordinary HashMap lookups expected constant time; resizing and collisions change costs. OpenJDK can treeify sufficiently populated buckets under conditions; exact mechanics are implementation details. Collections are not automatically thread-safe.', 'import java.util.*;
public class Main {
    public static void main(String[] args) {
        Map<String,Integer> counts=new TreeMap<>();
        for(String word:new String[]{"java","sql","java"}) counts.merge(word,1,Integer::sum);
        System.out.println(counts);
    }
}', '{java=2, sql=1}', 'Count word frequencies, change between TreeMap and HashMap, and explain why output order differs.', 'Why must equals and hashCode agree?', 'Equal keys must locate compatible hash buckets before equality is checked; unequal keys may collide.', 'hashmap'),
('20000000-0000-0000-0000-000000000010', '10000000-0000-0000-0000-000000000001', 'generics-enums-records', 'Generics, enums & records', 'Express type constraints and model domain data.', 10, 'INTERMEDIATE', 45, 'Generics', '## Learning outcomes
- Explain generic invariance and PECS.
- Model controlled states using an enum.
- Use records for transparent shallowly immutable data.

## Generics
List<String> promises string elements at compile time. List<Integer> is not a subtype of List<Number>. Use ? extends Number for reading numbers and ? super Integer for consuming integers when appropriate.

## Enums and records
An enum declares a closed set of instances and may contain methods. Records automatically provide component accessors and value-oriented methods. Compact constructors can enforce constraints. Components are final, but referenced objects may remain mutable.

## Common mistakes
Using raw types, assuming generic type arguments exist at runtime, and treating a record as deeply immutable.', 'Type erasure preserves compatibility with non-generic bytecode but restricts runtime generic type testing. Records cannot extend arbitrary classes; defensive copies may be needed for mutable components.', 'import java.math.BigDecimal;
public class Main {
    enum Status { CREATED, PAID }
    record Order(String id, BigDecimal amount, Status status) {}
    public static void main(String[] args) {
        var order=new Order("A1",new BigDecimal("19.95"),Status.PAID);
        System.out.println(order.id()+" "+order.status());
    }
}', 'A1 PAID', 'Add a compact constructor validating amount and an enum with a terminal-state method.', 'What is PECS?', 'Producer extends, consumer super: choose wildcard bounds based on how the API uses values.', 'oop'),
('20000000-0000-0000-0000-000000000011', '10000000-0000-0000-0000-000000000002', 'streams-lambdas', 'Lambdas & Stream pipelines', 'Transform data with declarative pipelines.', 1, 'INTERMEDIATE', 35, 'Streams', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
A lambda implements a functional interface. Stream intermediate operations such as filter and map are lazy; a terminal operation triggers traversal. Avoid side effects and reuse of consumed streams. Use Optional to represent a possibly absent result rather than calling get blindly.

## Engineering exercise
Find the sum of even order amounts.', 'Parallel streams need independent operations, suitable workloads and correct reduction; they are not a universal performance improvement.', 'import java.util.*; public class Main { public static void main(String[] a){ System.out.println(List.of(1,2,3,4).stream().filter(n->n%2==0).map(n->n*n).toList()); }}', '[4, 16]', 'Find the sum of even order amounts.', 'When does a stream execute?', 'A terminal operation generally triggers traversal of the lazy pipeline.', 'trace'),
('20000000-0000-0000-0000-000000000012', '10000000-0000-0000-0000-000000000003', 'threads', 'Threads, races & virtual threads', 'Understand coordination and data races.', 1, 'ADVANCED', 40, 'Concurrency', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Threads can interleave operations. A read-modify-write operation such as count++ is not atomic. Use appropriate synchronization, atomic values or confinement. Virtual threads make many blocking workloads cheaper to schedule but do not solve data races or speed up CPU-bound operations.

## Engineering exercise
Run two threads updating a counter and compare atomic vs unprotected increments.', 'The Java Memory Model defines happens-before relationships. Locks provide mutual exclusion and visibility; volatile provides visibility but not atomic compound operations.', 'import java.util.concurrent.atomic.AtomicInteger; public class Main { public static void main(String[] a)throws Exception{ var n=new AtomicInteger(); var t=Thread.startVirtualThread(n::incrementAndGet); t.join(); System.out.println(n.get()); }}', '1', 'Run two threads updating a counter and compare atomic vs unprotected increments.', 'Does volatile make increment atomic?', 'No. It provides visibility/ordering, but a read-modify-write still requires coordination.', 'threads'),
('20000000-0000-0000-0000-000000000013', '10000000-0000-0000-0000-000000000004', 'spring-di', 'Dependency injection & Spring Boot', 'Separate object wiring from business behavior.', 1, 'INTERMEDIATE', 35, 'Spring', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Spring manages beans in an application context. Constructor injection declares dependencies explicitly and makes testing easier. Boot configures components from classpath and configuration. Controllers handle HTTP; services implement use cases; repositories handle persistence.

## Engineering exercise
Create a service that receives a repository in its constructor; test using a fake.', 'Beware proxy-based interception and self-invocation in transaction/AOP scenarios. Keep transactional boundaries at cohesive service operations.', 'public class Main { interface Repository { String find(); } record Service(Repository repo){ String greet(){return repo.find();} } public static void main(String[] a){System.out.println(new Service(()->"Hello Spring").greet());}}', 'Hello Spring', 'Create a service that receives a repository in its constructor; test using a fake.', 'Why prefer constructor injection?', 'Required dependencies are explicit and easy to replace and test.', 'oop'),
('20000000-0000-0000-0000-000000000014', '10000000-0000-0000-0000-000000000005', 'http-rest', 'HTTP & REST API contracts', 'Design predictable HTTP endpoints.', 1, 'INTERMEDIATE', 35, 'HTTP', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Resources are represented through URIs and HTTP methods. GET should not mutate state; PUT generally replaces a resource representation and is idempotent by semantics; POST commonly creates or triggers an operation. Use appropriate status codes and structured validation errors.

## Engineering exercise
Specify endpoints for creating, reading, updating and listing orders.', 'Idempotency keys and uniqueness constraints can prevent duplicate processing for retried POST requests. Do not expose internal exception messages or credentials.', 'public class Main { public static void main(String[] a){System.out.println("GET /orders/42 -> 200 OK");}}', 'GET /orders/42 -> 200 OK', 'Specify endpoints for creating, reading, updating and listing orders.', 'What does idempotency mean?', 'Repeated equivalent requests have the same intended server-side effect as one request.', 'trace'),
('20000000-0000-0000-0000-000000000015', '10000000-0000-0000-0000-000000000006', 'jpa-transactions', 'Entities, persistence & transactions', 'Understand ORM identity and transactional changes.', 1, 'INTERMEDIATE', 35, 'JPA', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Entities map identity and state to database rows. A persistence context tracks managed entities and flushes changes. Define transactions around cohesive business operations. Fetching associations carelessly may trigger N+1 queries, so inspect actual SQL and select fetch strategies deliberately.

## Engineering exercise
Sketch an entity with an ID and status, then describe a transaction that updates it.', 'Lazy associations need an active persistence context when initialized. Optimistic locking with version fields detects conflicting updates; pessimistic locks trade concurrency for coordination.', 'public class Main { record Order(long id,String status){} public static void main(String[] a){System.out.println(new Order(1,"PAID"));}}', 'Order[id=1, status=PAID]', 'Sketch an entity with an ID and status, then describe a transaction that updates it.', 'What is N+1?', 'An initial query followed by one extra query per returned row/association.', 'oop'),
('20000000-0000-0000-0000-000000000016', '10000000-0000-0000-0000-000000000007', 'sql-relations', 'SQL, joins & indexes', 'Understand relational queries and constraints.', 1, 'INTERMEDIATE', 40, 'SQL', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
A table represents a relation; primary keys identify rows and foreign keys maintain references. Joins combine related rows, while WHERE filters and GROUP BY aggregates. Indexes improve some access patterns at the cost of maintenance and storage.

## Engineering exercise
Create customers and orders tables locally; write an inner join and an aggregate query.', 'Use EXPLAIN to inspect plans. Transactions provide atomicity, and isolation determines what changes concurrent transactions can observe. Parameterize SQL rather than concatenating inputs.', 'public class Main { public static void main(String[] a){System.out.println("SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id;");}}', 'SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id;', 'Create customers and orders tables locally; write an inner join and an aggregate query.', 'Why not index every column?', 'Indexes consume storage and add write maintenance; benefit depends on query patterns.', 'trace'),
('20000000-0000-0000-0000-000000000017', '10000000-0000-0000-0000-000000000008', 'events', 'Messaging & event delivery', 'Reason about asynchronous event processing.', 1, 'ADVANCED', 40, 'Messaging', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Producers publish messages and consumers handle them asynchronously. Broker features differ: Kafka uses partitioned logs and offsets; queue brokers often route and acknowledge deliveries. Design for retries and possible duplicate deliveries.

## Engineering exercise
Design a consumer that avoids applying an event twice using a database constraint.', 'An outbox can connect database changes with event publishing without an unsafe dual-write assumption. Consumers should use durable idempotency and acknowledge only after required effects succeed.', 'public class Main { public static void main(String[] a){var seen=new java.util.HashSet<String>();for(String id:new String[]{"e1","e1","e2"})if(seen.add(id))System.out.println(id);}}', 'e1
e2', 'Design a consumer that avoids applying an event twice using a database constraint.', 'Why is at-least-once not exactly-once business processing?', 'Delivery may repeat; the consumer must make its business effects idempotent.', 'threads'),
('20000000-0000-0000-0000-000000000018', '10000000-0000-0000-0000-000000000009', 'maven-ci', 'Build tools & CI pipelines', 'Build and validate reproducible software.', 1, 'INTERMEDIATE', 30, 'Build', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Maven and Gradle manage dependencies and execute build tasks. Maven lifecycle phases include compile, test and package. CI runs repeatable checks on clean environments; pin supported tool versions, keep lockfiles where applicable and separate secrets from source.

## Engineering exercise
Run mvn test and mvn package in the academy backend.', 'Use artifact checksums, dependency reviews and least-privilege workflow permissions. A successful build is not proof of deployment safety.', 'public class Main { public static void main(String[] a){System.out.println("compile -> test -> package");}}', 'compile -> test -> package', 'Run mvn test and mvn package in the academy backend.', 'Why run tests in CI?', 'A clean, repeatable pipeline catches regressions before integration or deployment.', 'trace'),
('20000000-0000-0000-0000-000000000019', '10000000-0000-0000-0000-000000000010', 'docker', 'Containers & orchestration', 'Package and operate services with explicit runtime configuration.', 1, 'ADVANCED', 35, 'Containers', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
A container image packages an application and runtime dependencies; containers instantiate images. Volumes persist data across container replacement. Compose defines related services locally. Kubernetes reconciles desired state of deployments, services and other resources.

## Engineering exercise
Inspect the academy Compose services, ports and volumes; explain how database persistence works.', 'Containers share a host kernel and are not a strong security boundary on their own. Use non-root users, limited capabilities, health checks and deliberate resource limits; never expose a Docker socket to untrusted code.', 'public class Main { public static void main(String[] a){System.out.println("image -> container -> service");}}', 'image -> container -> service', 'Inspect the academy Compose services, ports and volumes; explain how database persistence works.', 'Image vs container?', 'An image is a packaged template; a container is a runtime instance.', 'trace'),
('20000000-0000-0000-0000-000000000020', '10000000-0000-0000-0000-000000000011', 'aws-foundations', 'AWS backend foundations', 'Choose cloud services based on responsibility.', 1, 'ADVANCED', 35, 'AWS', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
EC2 provides virtual machines; RDS manages relational database infrastructure; S3 stores objects. IAM defines identity and permissions. VPC networking controls connectivity. Start from requirements, then decide managed service boundaries, capacity and operational costs.

## Engineering exercise
Draw a deployment containing an application, private database and artifact storage.', 'Use least-privilege IAM, private networking for databases, monitored backups and recovery drills. Understand shared responsibility and cost limits before deploying.', 'public class Main { public static void main(String[] a){System.out.println("app -> managed database + object storage");}}', 'app -> managed database + object storage', 'Draw a deployment containing an application, private database and artifact storage.', 'Why use a managed relational database?', 'It reduces some operational maintenance, but application schema, access and recovery planning remain your responsibility.', 'trace'),
('20000000-0000-0000-0000-000000000021', '10000000-0000-0000-0000-000000000012', 'strategy-design', 'Strategy & scalable design', 'Use explicit interfaces and reason about system boundaries.', 1, 'ADVANCED', 40, 'Architecture', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Strategy encapsulates interchangeable algorithms behind a contract. Prefer clear module boundaries before splitting services. System design starts from functions and quality attributes: throughput, latency, durability, consistency and operating cost. Describe failure modes and bottlenecks rather than only drawing boxes.

## Engineering exercise
Design a URL shortener including API, data model, collision strategy and cache decisions.', 'A cache adds invalidation and consistency problems. Queues can smooth bursts but introduce delayed work and retry semantics. Estimate load and document trade-offs.', 'public class Main { interface Strategy{int apply(int x);} public static void main(String[] a){Strategy doubleIt=x->x*2;System.out.println(doubleIt.apply(7));}}', '14', 'Design a URL shortener including API, data model, collision strategy and cache decisions.', 'When would you split a monolith?', 'When justified by independent scaling, releases, ownership or isolation needs; weigh distributed complexity.', 'oop'),
('20000000-0000-0000-0000-000000000022', '10000000-0000-0000-0000-000000000013', 'test-observe', 'Testing & observability', 'Verify behavior and diagnose production failures.', 1, 'INTERMEDIATE', 35, 'Quality', '## Learning outcomes
- Understand the concept and its practical use.
- Explain its trade-offs in a backend application.

## Concept
Unit tests check focused logic; integration tests exercise collaborating real components such as a database. Assertions should express behaviors, including error paths. Structured logs record events, metrics summarize trends and traces connect requests across boundaries.

## Engineering exercise
Write a JUnit test for a normal and rejected input; describe one metric and one trace span.', 'Testcontainers can provide realistic infrastructure in integration tests. Track latency distributions and error rates instead of only averages; avoid logging sensitive data and propagate trace context.', 'public class Main { static int add(int a,int b){return a+b;} public static void main(String[] a){if(add(2,3)!=5)throw new AssertionError();System.out.println("PASS");}}', 'PASS', 'Write a JUnit test for a normal and rejected input; describe one metric and one trace span.', 'How do logs, metrics and traces differ?', 'Logs describe events, metrics aggregate measurements, traces represent a request flow.', 'trace');
INSERT INTO questions (id, lesson_id, sort_order, prompt, option_a, option_b, option_c, option_d, correct_option, explanation) VALUES
('30000000-0000-0000-0001-000000000001', '20000000-0000-0000-0000-000000000001', 1, 'What produces Java bytecode?', 'JVM only', 'javac', 'PostgreSQL', 'The garbage collector', 1, 'javac normally compiles .java files to .class files.'),
('30000000-0000-0000-0001-000000000002', '20000000-0000-0000-0000-000000000001', 2, 'Which command launches the compiled Main class?', 'java Main', 'javac Main', 'java Main.class', 'javap Main', 0, 'Use the class name with java, not the file suffix.'),
('30000000-0000-0000-0002-000000000001', '20000000-0000-0000-0000-000000000002', 1, 'What is the output of (int) 7.9?', '8', '7', '7.9', 'Compilation error', 1, 'Narrowing floating point to int truncates toward zero.'),
('30000000-0000-0000-0002-000000000002', '20000000-0000-0000-0000-000000000002', 2, 'Which is the best starting point for exact currency arithmetic?', 'float', 'double', 'BigDecimal from decimal text', 'char', 2, 'Decimal text avoids introducing binary floating-point rounding.'),
('30000000-0000-0000-0003-000000000001', '20000000-0000-0000-0000-000000000003', 1, 'How many scores pass in this example?', '3', '4', '5', '0', 1, 'All except 64 meet the threshold.'),
('30000000-0000-0000-0003-000000000002', '20000000-0000-0000-0000-000000000003', 2, 'For array length n, the final valid index is?', 'n', 'n+1', 'n-1', '0 always', 2, 'Array indexing begins at zero.'),
('30000000-0000-0000-0004-000000000001', '20000000-0000-0000-0000-000000000004', 1, 'What is printed by the example?', '99', '102', '8', '5', 2, 'Reassign changes only its local copy, so add uses 5 and 3.'),
('30000000-0000-0000-0004-000000000002', '20000000-0000-0000-0000-000000000004', 2, 'Can return type alone distinguish overloads?', 'Yes', 'No', 'Only for static methods', 'Only for records', 1, 'The overload signature must differ by parameter types.'),
('30000000-0000-0000-0005-000000000001', '20000000-0000-0000-0000-000000000005', 1, 'Which principle hides internal state?', 'Polymorphism', 'Encapsulation', 'Overloading', 'Serialization', 1, 'Encapsulation protects invariants through an intentional public API.'),
('30000000-0000-0000-0005-000000000002', '20000000-0000-0000-0000-000000000005', 2, 'What selects an overridden instance method?', 'Actual object at runtime', 'Return type only', 'Database', 'Filename', 0, 'Dynamic dispatch uses the runtime type.'),
('30000000-0000-0000-0006-000000000001', '20000000-0000-0000-0000-000000000006', 1, 'Which keyword raises an exception?', 'throws', 'finally', 'throw', 'catch', 2, 'throw uses a throwable instance.'),
('30000000-0000-0000-0006-000000000002', '20000000-0000-0000-0000-000000000006', 2, 'What should wrapping an exception preserve?', 'Nothing', 'The original cause', 'Only a status code', 'The password', 1, 'Retaining the cause helps root-cause analysis.'),
('30000000-0000-0000-0007-000000000001', '20000000-0000-0000-0000-000000000007', 1, 'Which class exposes readString?', 'FileReader only', 'Files', 'Path', 'System', 1, 'Files contains static filesystem utility methods.'),
('30000000-0000-0000-0007-000000000002', '20000000-0000-0000-0000-000000000007', 2, 'What is a concern with reading an unbounded file all at once?', 'Compilation always fails', 'Memory exhaustion', 'No concern', 'CPU becomes zero', 1, 'Use streaming or enforce input limits.'),
('30000000-0000-0000-0008-000000000001', '20000000-0000-0000-0000-000000000008', 1, 'What does equals compare for Strings?', 'Content', 'Only identity', 'Addresses exposed by Java', 'Length only', 0, 'String overrides equals with content equality.'),
('30000000-0000-0000-0008-000000000002', '20000000-0000-0000-0000-000000000008', 2, 'Which tool fits repeated appends?', 'StringBuilder', 'ClassLoader', 'HashSet', 'Scanner always', 0, 'StringBuilder is mutable and designed for building text.'),
('30000000-0000-0000-0009-000000000001', '20000000-0000-0000-0000-000000000009', 1, 'Which interface represents unique values?', 'List', 'Set', 'Map only', 'Queue', 1, 'Set defines uniqueness.'),
('30000000-0000-0000-0009-000000000002', '20000000-0000-0000-0000-000000000009', 2, 'What does equal key objects require?', 'Different hash codes', 'Same hash code', 'Same identity', 'Sorted iteration', 1, 'The equals/hashCode contract requires equal objects to have equal hash codes.'),
('30000000-0000-0000-0010-000000000001', '20000000-0000-0000-0000-000000000010', 1, 'Is List<Integer> a subtype of List<Number>?', 'Yes', 'No', 'Only in Java 21', 'Only when empty', 1, 'Java generic types are invariant.'),
('30000000-0000-0000-0010-000000000002', '20000000-0000-0000-0000-000000000010', 2, 'Are record components deeply immutable?', 'Always', 'No, referenced objects can be mutable', 'Only with var', 'Only when serialized', 1, 'Final component references do not freeze the referenced objects.'),
('30000000-0000-0000-0011-000000000001', '20000000-0000-0000-0000-000000000011', 1, 'Which operation is terminal?', 'map', 'filter', 'toList', 'peek', 2, 'toList collects results.'),
('30000000-0000-0000-0011-000000000002', '20000000-0000-0000-0000-000000000011', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0012-000000000001', '20000000-0000-0000-0000-000000000012', 1, 'Which operation is atomic on AtomicInteger?', 'n++', 'incrementAndGet', 'two separate get/set', 'println', 1, 'incrementAndGet is an atomic read-modify-write.'),
('30000000-0000-0000-0012-000000000002', '20000000-0000-0000-0000-000000000012', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0013-000000000001', '20000000-0000-0000-0000-000000000013', 1, 'Which layer should implement business rules?', 'HTML template', 'Service', 'Database driver only', 'Controller always', 1, 'Service is a useful application/use-case boundary.'),
('30000000-0000-0000-0013-000000000002', '20000000-0000-0000-0000-000000000013', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0014-000000000001', '20000000-0000-0000-0000-000000000014', 1, 'Which method should be safe/read-only?', 'POST', 'DELETE', 'GET', 'PATCH', 2, 'GET is a safe method.'),
('30000000-0000-0000-0014-000000000002', '20000000-0000-0000-0000-000000000014', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0015-000000000001', '20000000-0000-0000-0000-000000000015', 1, 'What tracks managed entities?', 'JVM stack only', 'Persistence context', 'React state', 'HTTP cache', 1, 'The persistence context manages entity identity and changes.'),
('30000000-0000-0000-0015-000000000002', '20000000-0000-0000-0000-000000000015', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0016-000000000001', '20000000-0000-0000-0000-000000000016', 1, 'Which clause groups rows for COUNT?', 'WHERE', 'ORDER BY', 'GROUP BY', 'LIMIT', 2, 'GROUP BY defines aggregation groups.'),
('30000000-0000-0000-0016-000000000002', '20000000-0000-0000-0000-000000000016', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0017-000000000001', '20000000-0000-0000-0000-000000000017', 1, 'What can happen with at-least-once delivery?', 'Duplicates', 'No messages ever', 'Guaranteed global order', 'No failures', 0, 'Retries may redeliver messages.'),
('30000000-0000-0000-0017-000000000002', '20000000-0000-0000-0000-000000000017', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0018-000000000001', '20000000-0000-0000-0000-000000000018', 1, 'Which Maven phase packages artifacts?', 'clean', 'package', 'validate only', 'deploy only', 1, 'package builds the distributable artifact.'),
('30000000-0000-0000-0018-000000000002', '20000000-0000-0000-0000-000000000018', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0019-000000000001', '20000000-0000-0000-0000-000000000019', 1, 'What persists PostgreSQL data across container recreation?', 'A named volume', 'The image tag', 'A port mapping', 'A log line', 0, 'Volumes persist data independently of the container.'),
('30000000-0000-0000-0019-000000000002', '20000000-0000-0000-0000-000000000019', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0020-000000000001', '20000000-0000-0000-0000-000000000020', 1, 'Which AWS service stores objects?', 'RDS', 'S3', 'IAM', 'VPC', 1, 'S3 is object storage.'),
('30000000-0000-0000-0020-000000000002', '20000000-0000-0000-0000-000000000020', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0021-000000000001', '20000000-0000-0000-0000-000000000021', 1, 'What does Strategy encapsulate?', 'Interchangeable behavior', 'A database password', 'Only logs', 'A container image', 0, 'Strategy separates algorithms behind a shared contract.'),
('30000000-0000-0000-0021-000000000002', '20000000-0000-0000-0000-000000000021', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.'),
('30000000-0000-0000-0022-000000000001', '20000000-0000-0000-0000-000000000022', 1, 'Which signal connects a request across services?', 'Trace', 'Compilation', 'CSS', 'Foreign key', 0, 'Distributed traces join related spans.'),
('30000000-0000-0000-0022-000000000002', '20000000-0000-0000-0000-000000000022', 2, 'Which statement is the best learning practice?', 'Ignore edge cases', 'Confirm behavior with a small test', 'Trust all defaults without inspection', 'Skip error handling', 1, 'Verify assumptions using observable evidence and tests.');
INSERT INTO labs (id, title, category, difficulty, summary, requirements, checklist) VALUES
('employee-api', 'Employee management API', 'PROJECT', 'BEGINNER', 'Create a Spring Boot CRUD API.', 'Deliver a REST service using persistence, validation and error responses.', 'Define Employee fields and constraints
Build service and repository
Implement paginated CRUD endpoints
Write normal and error-path integration tests'),
('order-events', 'Event-driven order workflow', 'PROJECT', 'ADVANCED', 'Process order events reliably.', 'Build an order pipeline with durable state changes and duplicate handling.', 'Define order status model
Create outbox and publish events
Implement idempotent consumer
Simulate retries and verify state'),
('auth-api', 'Authentication service', 'PROJECT', 'INTERMEDIATE', 'Build account and session handling.', 'Design a service with credential hashing, session expiry and authorization.', 'Define identity schema
Implement secure credential storage
Verify access checks
Test invalid and expired sessions'),
('url-shortener', 'URL shortener', 'DESIGN', 'INTERMEDIATE', 'Design a reliable link service.', 'Describe create and redirect APIs, identifiers, storage, caching and failure handling.', 'Estimate reads and writes
Choose ID and persistence strategy
Specify cache and invalidation
Discuss availability and abuse prevention'),
('booking-system', 'Booking system', 'DESIGN', 'ADVANCED', 'Prevent conflicting reservations.', 'Design reservation consistency, payment boundaries and recovery.', 'Define ownership and API
Model transaction and concurrency constraints
Explain retries and idempotency
Describe observability and capacity'),
('notification-platform', 'Notification platform', 'DESIGN', 'ADVANCED', 'Deliver multi-channel notifications.', 'Design asynchronous notification delivery, retries and preferences.', 'Specify user preferences and API
Design queues and worker boundaries
Define retry and deduplication
Describe latency, failure and monitoring');
