-- Version comparisons and original challenge/test fixtures.
INSERT INTO lesson_evolution SELECT id,8,'Compile classes with javac and run java Main.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='java-basics';
INSERT INTO lesson_evolution SELECT id,11,'Use the Java 11 source-file launcher for a single-file program, or the traditional two-step workflow.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='java-basics';
INSERT INTO lesson_evolution SELECT id,17,'The traditional class entry point remains supported.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='java-basics';
INSERT INTO lesson_evolution SELECT id,21,'The traditional entry point remains supported.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='java-basics';
INSERT INTO lesson_evolution SELECT id,25,'Compact source files and instance main methods offer a simpler entry point; conventional classes remain suitable for services.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='java-basics';
INSERT INTO lesson_evolution SELECT id,8,'Use explicit local types.','Version-specific comparison','public class Main { public static void main(String[] a) { int count=3; System.out.println(count); }}','3' FROM lessons WHERE slug='java-types';
INSERT INTO lesson_evolution SELECT id,11,'Local variable inference var (Java 10) is available for initialized locals.','Version-specific comparison','public class Main { public static void main(String[] a) { var count=3; System.out.println(count); }}','3' FROM lessons WHERE slug='java-types';
INSERT INTO lesson_evolution SELECT id,17,'var still has a static inferred type; it is not dynamic typing.','Version-specific comparison','public class Main { public static void main(String[] a) { var count=3; System.out.println(count); }}','3' FROM lessons WHERE slug='java-types';
INSERT INTO lesson_evolution SELECT id,21,'Same static type rules; use patterns for safe type tests.','Version-specific comparison','public class Main { public static void main(String[] a) { var count=3; System.out.println(count); }}','3' FROM lessons WHERE slug='java-types';
INSERT INTO lesson_evolution SELECT id,25,'Use explicit types for public APIs; var remains local inference.','Version-specific comparison','public class Main { public static void main(String[] a) { var count=3; System.out.println(count); }}','3' FROM lessons WHERE slug='java-types';
INSERT INTO lesson_evolution SELECT id,8,'Use if/else, loops and colon-label switch statements with deliberate break.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='control-flow';
INSERT INTO lesson_evolution SELECT id,11,'Traditional switch remains; no final switch expressions until Java 14.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='control-flow';
INSERT INTO lesson_evolution SELECT id,17,'Switch expressions with arrow labels are final; avoid accidental fall-through.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='control-flow';
INSERT INTO lesson_evolution SELECT id,21,'Pattern switch adds exhaustive type dispatch and guards.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='control-flow';
INSERT INTO lesson_evolution SELECT id,25,'Pattern switch remains; keep handling null and exhaustiveness explicit.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='control-flow';
INSERT INTO lesson_evolution SELECT id,8,'Define explicit parameter and return types; lambdas can pass behavior.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='methods';
INSERT INTO lesson_evolution SELECT id,11,'Same method contract; var is not a method parameter type.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='methods';
INSERT INTO lesson_evolution SELECT id,17,'Records generate accessor methods; conventional methods unchanged.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='methods';
INSERT INTO lesson_evolution SELECT id,21,'Record patterns can bind components at call sites.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='methods';
INSERT INTO lesson_evolution SELECT id,25,'Methods retain pass-by-value; compact main only simplifies entry points.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='methods';
INSERT INTO lesson_evolution SELECT id,8,'Use classes, interfaces, abstract classes and composition.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='oop';
INSERT INTO lesson_evolution SELECT id,11,'Same principles; module boundaries can also restrict access.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='oop';
INSERT INTO lesson_evolution SELECT id,17,'Records provide transparent data carriers; sealed classes constrain subtype sets.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='oop';
INSERT INTO lesson_evolution SELECT id,21,'Pattern switch can handle a finite hierarchy exhaustively.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='oop';
INSERT INTO lesson_evolution SELECT id,25,'Same modeling tools; prefer composition for changing behavior.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='oop';
INSERT INTO lesson_evolution SELECT id,8,'Use try/catch/finally and try-with-resources for closeable objects.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='exceptions';
INSERT INTO lesson_evolution SELECT id,11,'An effectively-final existing resource can be used in try-with-resources (Java 9).','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='exceptions';
INSERT INTO lesson_evolution SELECT id,17,'Exception contracts and suppressed exceptions remain the same.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='exceptions';
INSERT INTO lesson_evolution SELECT id,21,'ExecutorService can use try-with-resources in modern Java.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='exceptions';
INSERT INTO lesson_evolution SELECT id,25,'Same exception contracts; preserve original causes and deadlines.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='exceptions';
INSERT INTO lesson_evolution SELECT id,8,'Use Files.readAllBytes or a buffered reader, and specify character encoding.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='file-io';
INSERT INTO lesson_evolution SELECT id,11,'Files.readString/writeString simplify text file operations.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='file-io';
INSERT INTO lesson_evolution SELECT id,17,'Specify charset explicitly to avoid environment-dependent behavior.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='file-io';
INSERT INTO lesson_evolution SELECT id,21,'UTF-8 is default for most standard APIs since Java 18; still specify cross-system encodings.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='file-io';
INSERT INTO lesson_evolution SELECT id,25,'Keep explicit charsets and bounded file reads.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='file-io';
INSERT INTO lesson_evolution SELECT id,8,'Use trim for legacy whitespace semantics and isEmpty; String is immutable.','Version-specific comparison','public class Main { public static void main(String[] a) { String s="  Java  "; System.out.println(s.trim()); }}','Java' FROM lessons WHERE slug='strings';
INSERT INTO lesson_evolution SELECT id,11,'strip, isBlank, lines, repeat provide Unicode-aware or concise operations.','Version-specific comparison','public class Main { public static void main(String[] a) { var s="  Java  "; System.out.println(s.strip()); }}','Java' FROM lessons WHERE slug='strings';
INSERT INTO lesson_evolution SELECT id,17,'Text blocks support multiline literal text (final Java 15).','Version-specific comparison','public class Main { public static void main(String[] a) { var s="  Java  "; System.out.println(s.strip()); }}','Java' FROM lessons WHERE slug='strings';
INSERT INTO lesson_evolution SELECT id,21,'Use text blocks for readable JSON/text, not string-concatenated SQL.','Version-specific comparison','public class Main { public static void main(String[] a) { var s="  Java  "; System.out.println(s.strip()); }}','Java' FROM lessons WHERE slug='strings';
INSERT INTO lesson_evolution SELECT id,25,'Same String APIs; use Locale.ROOT for machine identifiers.','Version-specific comparison','public class Main { public static void main(String[] a) { var s="  Java  "; System.out.println(s.strip()); }}','Java' FROM lessons WHERE slug='strings';
INSERT INTO lesson_evolution SELECT id,8,'HashMap, HashSet, List and Collections are available; use Arrays.asList or explicit mutable copies.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { List<String> list=Arrays.asList("A","B"); System.out.println(list.get(0)); }}','A' FROM lessons WHERE slug='collections';
INSERT INTO lesson_evolution SELECT id,11,'List.of/Set.of/Map.of (Java 9) create unmodifiable collections and reject null.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { List<String> list=Arrays.asList("A","B"); System.out.println(list.get(0)); }}','A' FROM lessons WHERE slug='collections';
INSERT INTO lesson_evolution SELECT id,17,'Use those factories or List.copyOf; preserve ordering and equality contracts.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { List<String> list=Arrays.asList("A","B"); System.out.println(list.get(0)); }}','A' FROM lessons WHERE slug='collections';
INSERT INTO lesson_evolution SELECT id,21,'Sequenced collections add getFirst/getLast/reversed for encounter-ordered types.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { List<String> list=List.of("A","B"); System.out.println(list.getFirst()); }}','A' FROM lessons WHERE slug='collections';
INSERT INTO lesson_evolution SELECT id,25,'Same sequenced and hash-based contracts; measure rather than assuming speed.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { List<String> list=List.of("A","B"); System.out.println(list.getFirst()); }}','A' FROM lessons WHERE slug='collections';
INSERT INTO lesson_evolution SELECT id,8,'Use generics and enums; model data with an ordinary final class and explicit accessors/equality.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='generics-enums-records';
INSERT INTO lesson_evolution SELECT id,11,'Records are not yet available; keep data classes or generated code.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='generics-enums-records';
INSERT INTO lesson_evolution SELECT id,17,'Records are final since Java 16; sealed types final in Java 17.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='generics-enums-records';
INSERT INTO lesson_evolution SELECT id,21,'Record patterns destructure records without manual accessors.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='generics-enums-records';
INSERT INTO lesson_evolution SELECT id,25,'Records remain shallowly immutable, not automatic deep copies.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='generics-enums-records';
INSERT INTO lesson_evolution SELECT id,8,'Java 8 introduces streams, lambdas and Collectors.toList.','Version-specific comparison','import java.util.*; import java.util.stream.*; public class Main { public static void main(String[] a) { System.out.println(Arrays.asList(1,2,3).stream().filter(n->n>1).collect(Collectors.toList())); }}','[2, 3]' FROM lessons WHERE slug='streams-lambdas';
INSERT INTO lesson_evolution SELECT id,11,'Use Java 9 additions takeWhile/dropWhile where suitable; Collectors.toList still supported.','Version-specific comparison','import java.util.*; import java.util.stream.*; public class Main { public static void main(String[] a) { System.out.println(Arrays.asList(1,2,3).stream().filter(n->n>1).collect(Collectors.toList())); }}','[2, 3]' FROM lessons WHERE slug='streams-lambdas';
INSERT INTO lesson_evolution SELECT id,17,'Stream.toList (Java 16) returns an unmodifiable list.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { System.out.println(List.of(1,2,3).stream().filter(n->n>1).toList()); }}','[2, 3]' FROM lessons WHERE slug='streams-lambdas';
INSERT INTO lesson_evolution SELECT id,21,'Same lazy stream semantics; do not confuse parallel streams and virtual threads.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { System.out.println(List.of(1,2,3).stream().filter(n->n>1).toList()); }}','[2, 3]' FROM lessons WHERE slug='streams-lambdas';
INSERT INTO lesson_evolution SELECT id,25,'Same stream principles; assess allocation and ordering.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a) { System.out.println(List.of(1,2,3).stream().filter(n->n>1).toList()); }}','[2, 3]' FROM lessons WHERE slug='streams-lambdas';
INSERT INTO lesson_evolution SELECT id,8,'Use platform threads and bounded executor pools.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='threads';
INSERT INTO lesson_evolution SELECT id,11,'Same platform threads; CompletableFuture remains useful for async composition.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='threads';
INSERT INTO lesson_evolution SELECT id,17,'Same model; tune bounded pools for workload.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='threads';
INSERT INTO lesson_evolution SELECT id,21,'Virtual threads are final; suitable for many waiting I/O tasks.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='threads';
INSERT INTO lesson_evolution SELECT id,25,'Virtual threads remain useful; scoped values can carry immutable request context.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='threads';
INSERT INTO lesson_evolution SELECT id,8,'Java 8 introduces standard functional interfaces and method references.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='functional-interfaces';
INSERT INTO lesson_evolution SELECT id,11,'Same API; prefer stable domain contracts.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='functional-interfaces';
INSERT INTO lesson_evolution SELECT id,17,'Same API; use records for data when appropriate.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='functional-interfaces';
INSERT INTO lesson_evolution SELECT id,21,'Same API; do not capture mutable request state in shared callbacks.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='functional-interfaces';
INSERT INTO lesson_evolution SELECT id,25,'Same API; scoped context can supplement explicit parameters when appropriate.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='functional-interfaces';
INSERT INTO lesson_evolution SELECT id,8,'Use map, flatMap, orElseGet and orElseThrow with supplier.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='optional-api';
INSERT INTO lesson_evolution SELECT id,11,'Optional.or/stream (Java 9) and no-arg orElseThrow (Java 10), isEmpty (Java 11).','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='optional-api';
INSERT INTO lesson_evolution SELECT id,17,'Same optional semantics; use at return boundaries.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='optional-api';
INSERT INTO lesson_evolution SELECT id,21,'Same API; avoid overuse inside persistence entities.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='optional-api';
INSERT INTO lesson_evolution SELECT id,25,'Same API; treat absence explicitly.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='optional-api';
INSERT INTO lesson_evolution SELECT id,8,'Collectors.groupingBy/counting/toList support Java 8 aggregation.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='stream-collectors';
INSERT INTO lesson_evolution SELECT id,11,'Same; use filtering and flatMapping downstream collectors where useful (Java 9).','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='stream-collectors';
INSERT INTO lesson_evolution SELECT id,17,'Stream.toList is not a replacement for every mutable collector.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='stream-collectors';
INSERT INTO lesson_evolution SELECT id,21,'Same grouping/order guarantees.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='stream-collectors';
INSERT INTO lesson_evolution SELECT id,25,'Same; explicit map supplier if ordering is required.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='stream-collectors';
INSERT INTO lesson_evolution SELECT id,8,'Use final classes with fields, constructor, accessors and equality; constrain constructors/package APIs manually.','Legacy alternative','public class Main { static final class Order { final int id; Order(int id){this.id=id;} int id(){return id;} } public static void main(String[] a){System.out.println(new Order(42).id());}}','42' FROM lessons WHERE slug='records-sealed';
INSERT INTO lesson_evolution SELECT id,11,'Records and sealed types unavailable.','Legacy alternative','public class Main { static final class Order { final int id; Order(int id){this.id=id;} int id(){return id;} } public static void main(String[] a){System.out.println(new Order(42).id());}}','42' FROM lessons WHERE slug='records-sealed';
INSERT INTO lesson_evolution SELECT id,17,'Records and sealed classes are final; use visitors or instanceof for branching.','Version-specific comparison','public class Main { record Order(int id) {} public static void main(String[] a){System.out.println(new Order(42).id());}}','42' FROM lessons WHERE slug='records-sealed';
INSERT INTO lesson_evolution SELECT id,21,'Switch patterns and record patterns support exhaustive hierarchy dispatch.','Version-specific comparison','public class Main { record Order(int id) {} public static void main(String[] a){System.out.println(new Order(42).id());}}','42' FROM lessons WHERE slug='records-sealed';
INSERT INTO lesson_evolution SELECT id,25,'Same; do not expose mutable collection fields without defensive copying.','Version-specific comparison','public class Main { record Order(int id) {} public static void main(String[] a){System.out.println(new Order(42).id());}}','42' FROM lessons WHERE slug='records-sealed';
INSERT INTO lesson_evolution SELECT id,8,'Use instanceof followed by cast, or polymorphic dispatch.','Legacy alternative','public class Main { public static void main(String[] a){Object v=7; if(v instanceof Integer) System.out.println((Integer)v); else System.out.println("other");}}','7' FROM lessons WHERE slug='pattern-switch';
INSERT INTO lesson_evolution SELECT id,11,'Use the same fallback; pattern switch is unavailable.','Legacy alternative','public class Main { public static void main(String[] a){Object v=7; if(v instanceof Integer) System.out.println((Integer)v); else System.out.println("other");}}','7' FROM lessons WHERE slug='pattern-switch';
INSERT INTO lesson_evolution SELECT id,17,'Use instanceof binding and conventional switch; pattern switch not final.','Legacy alternative','public class Main { public static void main(String[] a){Object v=7; if(v instanceof Integer) System.out.println((Integer)v); else System.out.println("other");}}','7' FROM lessons WHERE slug='pattern-switch';
INSERT INTO lesson_evolution SELECT id,21,'Final pattern switch, guards and record patterns.','Version-specific comparison','public class Main { public static void main(String[] a){Object v=7; System.out.println(switch(v){case Integer i -> i.toString(); default -> "other";});}}','7' FROM lessons WHERE slug='pattern-switch';
INSERT INTO lesson_evolution SELECT id,25,'Same final pattern features; do not enable preview features silently.','Version-specific comparison','public class Main { public static void main(String[] a){Object v=7; System.out.println(switch(v){case Integer i -> i.toString(); default -> "other";});}}','7' FROM lessons WHERE slug='pattern-switch';
INSERT INTO lesson_evolution SELECT id,8,'Use list.get(0), get(size-1), deque ends and copied reverse lists.','Legacy alternative','import java.util.*; public class Main { public static void main(String[] a){List<String> l=Arrays.asList("A","B");System.out.println(l.get(l.size()-1));}}','B' FROM lessons WHERE slug='sequenced-collections';
INSERT INTO lesson_evolution SELECT id,11,'Same fallback.','Legacy alternative','import java.util.*; public class Main { public static void main(String[] a){List<String> l=Arrays.asList("A","B");System.out.println(l.get(l.size()-1));}}','B' FROM lessons WHERE slug='sequenced-collections';
INSERT INTO lesson_evolution SELECT id,17,'Same fallback.','Legacy alternative','import java.util.*; public class Main { public static void main(String[] a){List<String> l=Arrays.asList("A","B");System.out.println(l.get(l.size()-1));}}','B' FROM lessons WHERE slug='sequenced-collections';
INSERT INTO lesson_evolution SELECT id,21,'Sequenced interfaces add consistent first/last access and reverse views.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a){var l=List.of("A","B");System.out.println(l.getLast());}}','B' FROM lessons WHERE slug='sequenced-collections';
INSERT INTO lesson_evolution SELECT id,25,'Same; reversed() is commonly a live view.','Version-specific comparison','import java.util.*; public class Main { public static void main(String[] a){var l=List.of("A","B");System.out.println(l.getLast());}}','B' FROM lessons WHERE slug='sequenced-collections';
INSERT INTO lesson_evolution SELECT id,8,'Java 8 introduces java.time; use Instant and explicit ZoneId.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='date-time-api';
INSERT INTO lesson_evolution SELECT id,11,'Same immutable time model.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='date-time-api';
INSERT INTO lesson_evolution SELECT id,17,'Same API; handle daylight transitions explicitly.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='date-time-api';
INSERT INTO lesson_evolution SELECT id,21,'Same API; do not infer timezone from deployment host.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='date-time-api';
INSERT INTO lesson_evolution SELECT id,25,'Same API; update timezone database with JDK patches.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='date-time-api';
INSERT INTO lesson_evolution SELECT id,8,'Use a bounded ExecutorService platform-thread pool and backpressure.','Legacy alternative','import java.util.concurrent.*; public class Main { public static void main(String[] a)throws Exception{ExecutorService e=Executors.newFixedThreadPool(2);try{System.out.println(e.submit(()->"done").get());}finally{e.shutdown();}}}','done' FROM lessons WHERE slug='virtual-threads';
INSERT INTO lesson_evolution SELECT id,11,'Use bounded pools or asynchronous I/O.','Legacy alternative','import java.util.concurrent.*; public class Main { public static void main(String[] a)throws Exception{ExecutorService e=Executors.newFixedThreadPool(2);try{System.out.println(e.submit(()->"done").get());}finally{e.shutdown();}}}','done' FROM lessons WHERE slug='virtual-threads';
INSERT INTO lesson_evolution SELECT id,17,'Use bounded pools; no final virtual threads.','Legacy alternative','import java.util.concurrent.*; public class Main { public static void main(String[] a)throws Exception{ExecutorService e=Executors.newFixedThreadPool(2);try{System.out.println(e.submit(()->"done").get());}finally{e.shutdown();}}}','done' FROM lessons WHERE slug='virtual-threads';
INSERT INTO lesson_evolution SELECT id,21,'Final virtual threads; cap downstream concurrency with semaphores and timeouts.','Version-specific comparison','import java.util.concurrent.*; public class Main { public static void main(String[] a)throws Exception{try(var e=Executors.newVirtualThreadPerTaskExecutor()){System.out.println(e.submit(()->"done").get());}}}','done' FROM lessons WHERE slug='virtual-threads';
INSERT INTO lesson_evolution SELECT id,25,'Virtual threads and final ScopedValue are available; avoid assuming unconstrained downstream capacity.','Version-specific comparison','import java.util.concurrent.*; public class Main { public static void main(String[] a)throws Exception{try(var e=Executors.newVirtualThreadPerTaskExecutor()){System.out.println(e.submit(()->"done").get());}}}','done' FROM lessons WHERE slug='virtual-threads';
INSERT INTO lesson_evolution SELECT id,8,'ExecutorService submit/Future.get; shut down in finally.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='executor-futures';
INSERT INTO lesson_evolution SELECT id,11,'Same explicit lifecycle.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='executor-futures';
INSERT INTO lesson_evolution SELECT id,17,'Same; universal AutoCloseable executor support is not yet present.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='executor-futures';
INSERT INTO lesson_evolution SELECT id,21,'ExecutorService supports try-with-resources; virtual-thread executor is an option.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='executor-futures';
INSERT INTO lesson_evolution SELECT id,25,'Same; scope and timeout still matter.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='executor-futures';
INSERT INTO lesson_evolution SELECT id,8,'Compose thenApply, thenCompose and thenCombine without blocking.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='completable-future';
INSERT INTO lesson_evolution SELECT id,11,'Java 9 timeout/completion APIs such as orTimeout are available.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='completable-future';
INSERT INTO lesson_evolution SELECT id,17,'Same; explicit executor for blocking tasks.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='completable-future';
INSERT INTO lesson_evolution SELECT id,21,'Virtual threads are an alternative for blocking-style composition; CompletionStage remains useful.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='completable-future';
INSERT INTO lesson_evolution SELECT id,25,'Same; choose based on task, cancellation and observability.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='completable-future';
INSERT INTO lesson_evolution SELECT id,8,'Use JDBC with try-with-resources; compatible drivers and explicit pools.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jdbc-pooling';
INSERT INTO lesson_evolution SELECT id,11,'Same; verify driver version.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jdbc-pooling';
INSERT INTO lesson_evolution SELECT id,17,'Same; confirm Jakarta/driver dependencies for framework.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jdbc-pooling';
INSERT INTO lesson_evolution SELECT id,21,'Virtual threads do not increase database pool capacity.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jdbc-pooling';
INSERT INTO lesson_evolution SELECT id,25,'Same; scoped request context is no substitute for correct connection ownership.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jdbc-pooling';
INSERT INTO lesson_evolution SELECT id,8,'Use HttpURLConnection or a compatible HTTP library.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='http-rest';
INSERT INTO lesson_evolution SELECT id,11,'The standard java.net.http.HttpClient is final.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='http-rest';
INSERT INTO lesson_evolution SELECT id,17,'Same client API; configure timeouts.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='http-rest';
INSERT INTO lesson_evolution SELECT id,21,'Use HttpClient or framework client; virtual threads support blocking orchestration.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='http-rest';
INSERT INTO lesson_evolution SELECT id,25,'Same HTTP semantics; check TLS and runtime policy.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='http-rest';
INSERT INTO lesson_evolution SELECT id,8,'Use ordinary DTO POJOs.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='rest-dto-contracts';
INSERT INTO lesson_evolution SELECT id,11,'Use ordinary DTO POJOs; check JSON library.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='rest-dto-contracts';
INSERT INTO lesson_evolution SELECT id,17,'Records are available for transparent immutable-reference DTOs.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='rest-dto-contracts';
INSERT INTO lesson_evolution SELECT id,21,'Use records and patterns where appropriate; keep validation.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='rest-dto-contracts';
INSERT INTO lesson_evolution SELECT id,25,'Same; check serialized contract rather than source syntax.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='rest-dto-contracts';
INSERT INTO lesson_evolution SELECT id,8,'Use a Java-8-compatible historical Spring generation; do not assume modern Spring Boot runs here.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='spring-di';
INSERT INTO lesson_evolution SELECT id,11,'Select a historically compatible framework; unsupported releases are not recommended for new deployments.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='spring-di';
INSERT INTO lesson_evolution SELECT id,17,'Use a supported Spring line with Java 17+ minimum; check jakarta migration.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='spring-di';
INSERT INTO lesson_evolution SELECT id,21,'Use current compatible Spring Boot and verify release requirements.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='spring-di';
INSERT INTO lesson_evolution SELECT id,25,'Verify framework and plugin support before upgrading to Java 25.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='spring-di';
INSERT INTO lesson_evolution SELECT id,8,'Use compatible profilers and instrumentation; availability/licensing of JFR differs by Java 8 build.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='tracing-profiling';
INSERT INTO lesson_evolution SELECT id,11,'JFR is generally available in OpenJDK 11.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='tracing-profiling';
INSERT INTO lesson_evolution SELECT id,17,'Use JFR and compatible agents; benchmark real workloads.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='tracing-profiling';
INSERT INTO lesson_evolution SELECT id,21,'Inspect virtual thread behavior with current profiling tools.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='tracing-profiling';
INSERT INTO lesson_evolution SELECT id,25,'Use a Java-25-compatible profiler and verify events.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='tracing-profiling';
INSERT INTO lesson_evolution SELECT id,8,'Use compiler source/target with correct Java 8 API/toolchain.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='maven-lifecycle';
INSERT INTO lesson_evolution SELECT id,11,'Use compiler --release to check both bytecode and available APIs.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='maven-lifecycle';
INSERT INTO lesson_evolution SELECT id,17,'Set --release 17 and actual CI toolchain.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='maven-lifecycle';
INSERT INTO lesson_evolution SELECT id,21,'Set --release 21 and test on JDK 21.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='maven-lifecycle';
INSERT INTO lesson_evolution SELECT id,25,'Set --release 25 and verify plugins/compiler targets.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='maven-lifecycle';
INSERT INTO lesson_evolution SELECT id,8,'Historical JPA uses javax.persistence; select compatible provider.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jpa-entity-mapping';
INSERT INTO lesson_evolution SELECT id,11,'Historical JPA stack may use javax; choose compatible supported provider.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jpa-entity-mapping';
INSERT INTO lesson_evolution SELECT id,17,'Modern Jakarta Persistence uses jakarta.persistence; migration may require source/dependency changes.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jpa-entity-mapping';
INSERT INTO lesson_evolution SELECT id,21,'Same modern Jakarta stack with compatible Hibernate release.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jpa-entity-mapping';
INSERT INTO lesson_evolution SELECT id,25,'Verify Hibernate, framework and JDBC driver support.','Version-specific comparison',NULL,NULL FROM lessons WHERE slug='jpa-entity-mapping';
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Core language and standard-library concepts remain relevant; use version-compatible syntax and libraries. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='core-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Choose APIs and language features available at your target release; compare equivalent code. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='modern-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: The safety and resource constraints remain; thread/executor choices vary by JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='concurrency' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Spring is a separate framework, not part of Java SE. Choose a supported Spring release and verify its JDK requirements. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='spring-boot' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: HTTP semantics do not change with JDK versions. Use a compatible client/server library. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='rest-apis' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Persistence semantics are shared; select a compatible JPA provider and check javax versus jakarta APIs. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='hibernate-jpa' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: SQL and transaction semantics are database-defined; verify JDBC driver and connection pool compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='database-sql' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Broker protocols and delivery guarantees do not depend on Java syntax. Verify client-library and JDK support. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='messaging' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Pin build tool, plugin and JDK versions; compile against the intended API level and run CI on that JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='build-ci-cd' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Container isolation and orchestration remain the same; select a supported JDK base image and remeasure resource settings. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='containers' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Cloud services are independent of the JDK; verify SDK and managed runtime compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='cloud-aws' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: The architecture principle is language-version independent; choose idioms supported by your target JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='design-system' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,8,'Java 8: Test semantics remain useful; pin framework/agent versions and validate against the target runtime. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='testing-observability' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT id,8,'Java 8: Study the existing real-world scenario and design contract. Its canonical Java 21 code may require migration or compatible dependencies. Check the JDK and framework release documentation before running.','Shared concept / reference',NULL,NULL FROM lessons ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Core language and standard-library concepts remain relevant; use version-compatible syntax and libraries. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='core-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Choose APIs and language features available at your target release; compare equivalent code. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='modern-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: The safety and resource constraints remain; thread/executor choices vary by JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='concurrency' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Spring is a separate framework, not part of Java SE. Choose a supported Spring release and verify its JDK requirements. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='spring-boot' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: HTTP semantics do not change with JDK versions. Use a compatible client/server library. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='rest-apis' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Persistence semantics are shared; select a compatible JPA provider and check javax versus jakarta APIs. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='hibernate-jpa' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: SQL and transaction semantics are database-defined; verify JDBC driver and connection pool compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='database-sql' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Broker protocols and delivery guarantees do not depend on Java syntax. Verify client-library and JDK support. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='messaging' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Pin build tool, plugin and JDK versions; compile against the intended API level and run CI on that JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='build-ci-cd' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Container isolation and orchestration remain the same; select a supported JDK base image and remeasure resource settings. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='containers' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Cloud services are independent of the JDK; verify SDK and managed runtime compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='cloud-aws' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: The architecture principle is language-version independent; choose idioms supported by your target JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='design-system' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,11,'Java 11: Test semantics remain useful; pin framework/agent versions and validate against the target runtime. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='testing-observability' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT id,11,'Java 11: Study the existing real-world scenario and design contract. Its canonical Java 21 code may require migration or compatible dependencies. Check the JDK and framework release documentation before running.','Shared concept / reference',NULL,NULL FROM lessons ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Core language and standard-library concepts remain relevant; use version-compatible syntax and libraries. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='core-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Choose APIs and language features available at your target release; compare equivalent code. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='modern-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: The safety and resource constraints remain; thread/executor choices vary by JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='concurrency' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Spring is a separate framework, not part of Java SE. Choose a supported Spring release and verify its JDK requirements. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='spring-boot' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: HTTP semantics do not change with JDK versions. Use a compatible client/server library. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='rest-apis' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Persistence semantics are shared; select a compatible JPA provider and check javax versus jakarta APIs. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='hibernate-jpa' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: SQL and transaction semantics are database-defined; verify JDBC driver and connection pool compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='database-sql' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Broker protocols and delivery guarantees do not depend on Java syntax. Verify client-library and JDK support. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='messaging' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Pin build tool, plugin and JDK versions; compile against the intended API level and run CI on that JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='build-ci-cd' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Container isolation and orchestration remain the same; select a supported JDK base image and remeasure resource settings. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='containers' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Cloud services are independent of the JDK; verify SDK and managed runtime compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='cloud-aws' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: The architecture principle is language-version independent; choose idioms supported by your target JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='design-system' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,17,'Java 17: Test semantics remain useful; pin framework/agent versions and validate against the target runtime. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='testing-observability' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT id,17,'Java 17: Study the existing real-world scenario and design contract. Its canonical Java 21 code may require migration or compatible dependencies. Check the JDK and framework release documentation before running.','Shared concept / reference',NULL,NULL FROM lessons ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Core language and standard-library concepts remain relevant; use version-compatible syntax and libraries. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='core-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Choose APIs and language features available at your target release; compare equivalent code. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='modern-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: The safety and resource constraints remain; thread/executor choices vary by JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='concurrency' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Spring is a separate framework, not part of Java SE. Choose a supported Spring release and verify its JDK requirements. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='spring-boot' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: HTTP semantics do not change with JDK versions. Use a compatible client/server library. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='rest-apis' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Persistence semantics are shared; select a compatible JPA provider and check javax versus jakarta APIs. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='hibernate-jpa' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: SQL and transaction semantics are database-defined; verify JDBC driver and connection pool compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='database-sql' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Broker protocols and delivery guarantees do not depend on Java syntax. Verify client-library and JDK support. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='messaging' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Pin build tool, plugin and JDK versions; compile against the intended API level and run CI on that JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='build-ci-cd' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Container isolation and orchestration remain the same; select a supported JDK base image and remeasure resource settings. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='containers' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Cloud services are independent of the JDK; verify SDK and managed runtime compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='cloud-aws' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: The architecture principle is language-version independent; choose idioms supported by your target JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='design-system' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,21,'Java 21: Test semantics remain useful; pin framework/agent versions and validate against the target runtime. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='testing-observability' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT id,21,'Java 21: Study the existing real-world scenario and design contract. Its canonical Java 21 code may require migration or compatible dependencies. Check the JDK and framework release documentation before running.','Shared concept / reference',NULL,NULL FROM lessons ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Core language and standard-library concepts remain relevant; use version-compatible syntax and libraries. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='core-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Choose APIs and language features available at your target release; compare equivalent code. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='modern-java' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: The safety and resource constraints remain; thread/executor choices vary by JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='concurrency' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Spring is a separate framework, not part of Java SE. Choose a supported Spring release and verify its JDK requirements. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='spring-boot' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: HTTP semantics do not change with JDK versions. Use a compatible client/server library. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='rest-apis' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Persistence semantics are shared; select a compatible JPA provider and check javax versus jakarta APIs. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='hibernate-jpa' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: SQL and transaction semantics are database-defined; verify JDBC driver and connection pool compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='database-sql' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Broker protocols and delivery guarantees do not depend on Java syntax. Verify client-library and JDK support. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='messaging' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Pin build tool, plugin and JDK versions; compile against the intended API level and run CI on that JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='build-ci-cd' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Container isolation and orchestration remain the same; select a supported JDK base image and remeasure resource settings. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='containers' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Cloud services are independent of the JDK; verify SDK and managed runtime compatibility. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='cloud-aws' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: The architecture principle is language-version independent; choose idioms supported by your target JDK. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='design-system' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT l.id,25,'Java 25: Test semantics remain useful; pin framework/agent versions and validate against the target runtime. The existing lesson explains the engineering use case, caveats and diagram; its canonical code is a Java 21 reference, not a portability guarantee.','Shared engineering concept',NULL,NULL FROM lessons l JOIN modules m ON m.id=l.module_id WHERE m.slug='testing-observability' ON CONFLICT DO NOTHING;
INSERT INTO lesson_evolution SELECT id,25,'Java 25: Study the existing real-world scenario and design contract. Its canonical Java 21 code may require migration or compatible dependencies. Check the JDK and framework release documentation before running.','Shared concept / reference',NULL,NULL FROM lessons ON CONFLICT DO NOTHING;
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'c32ad338-8645-52c0-b2c7-353266e6b08f'::uuid,id,'java11-http-client','Java 11 HTTP client','Java 11 standardizes java.net.http.HttpClient. It supports synchronous and asynchronous HTTP requests.',201,'INTERMEDIATE',25,'Java evolution','## Why it matters
Java 11 standardizes java.net.http.HttpClient. It supports synchronous and asynchronous HTTP requests.

## Real-world use
Use it to integrate service calls with explicit deadlines.

## Evolution
Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','public class Main { public static void main(String[] a) { System.out.println(java.net.http.HttpClient.newHttpClient().version()); }}','HTTP_2','Explain the before-and-after approaches and modify the sample.','When should this feature be used?','Use it to integrate service calls with explicit deadlines.','{"title": "Java 11 HTTP client", "stages": [{"label": "Input", "note": "Use it to integrate service calls with explicit deadlines."}, {"label": "Java API", "note": "Java 11 standardizes java.net.http.HttpClient. It supports synchronous and asynchronous HTTP requests."}, {"label": "Output", "note": "HTTP_2"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO edition_lessons SELECT version,'c32ad338-8645-52c0-b2c7-353266e6b08f'::uuid FROM java_editions WHERE version>=11;
INSERT INTO lesson_evolution VALUES('c32ad338-8645-52c0-b2c7-353266e6b08f',11,'Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println(java.net.http.HttpClient.newHttpClient().version()); }}','HTTP_2');
INSERT INTO lesson_evolution VALUES('c32ad338-8645-52c0-b2c7-353266e6b08f',17,'Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println(java.net.http.HttpClient.newHttpClient().version()); }}','HTTP_2');
INSERT INTO lesson_evolution VALUES('c32ad338-8645-52c0-b2c7-353266e6b08f',21,'Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println(java.net.http.HttpClient.newHttpClient().version()); }}','HTTP_2');
INSERT INTO lesson_evolution VALUES('c32ad338-8645-52c0-b2c7-353266e6b08f',25,'Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println(java.net.http.HttpClient.newHttpClient().version()); }}','HTTP_2');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES('30e4d3a2-0f1f-5c9b-bc10-9cdbfa6ede8d','c32ad338-8645-52c0-b2c7-353266e6b08f',1,'Which statement correctly describes Java 11 HTTP client?','Java 11 standardizes java.net.http.HttpClient. It supports synchronous and asynchronous HTTP requests.','It automatically makes every operation thread-safe.','It requires no version compatibility checks.','It removes the need to test runtime behavior.',0,'Java 8 needs HttpURLConnection or another compatible client. Java 11+ uses the standard client; later JDKs retain its HTTP semantics.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '51dd81b0-a562-54b1-8c3f-7dde9f9f2545'::uuid,id,'java11-string-apis','Java 11 String APIs','strip, isBlank and lines improve processing Unicode whitespace and multiline text.',202,'INTERMEDIATE',25,'Java evolution','## Why it matters
strip, isBlank and lines improve processing Unicode whitespace and multiline text.

## Real-world use
Normalize imported customer data and log lines.

## Evolution
Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','public class Main { public static void main(String[] a) { System.out.println("  Java  ".strip()); }}','Java','Explain the before-and-after approaches and modify the sample.','When should this feature be used?','Normalize imported customer data and log lines.','{"title": "Java 11 String APIs", "stages": [{"label": "Input", "note": "Normalize imported customer data and log lines."}, {"label": "Java API", "note": "strip, isBlank and lines improve processing Unicode whitespace and multiline text."}, {"label": "Output", "note": "Java"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO edition_lessons SELECT version,'51dd81b0-a562-54b1-8c3f-7dde9f9f2545'::uuid FROM java_editions WHERE version>=11;
INSERT INTO lesson_evolution VALUES('51dd81b0-a562-54b1-8c3f-7dde9f9f2545',11,'Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println("  Java  ".strip()); }}','Java');
INSERT INTO lesson_evolution VALUES('51dd81b0-a562-54b1-8c3f-7dde9f9f2545',17,'Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println("  Java  ".strip()); }}','Java');
INSERT INTO lesson_evolution VALUES('51dd81b0-a562-54b1-8c3f-7dde9f9f2545',21,'Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println("  Java  ".strip()); }}','Java');
INSERT INTO lesson_evolution VALUES('51dd81b0-a562-54b1-8c3f-7dde9f9f2545',25,'Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.','Version-specific lesson','public class Main { public static void main(String[] a) { System.out.println("  Java  ".strip()); }}','Java');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES('809f5507-4809-501e-bbdb-b6e86ba77f82','51dd81b0-a562-54b1-8c3f-7dde9f9f2545',1,'Which statement correctly describes Java 11 String APIs?','strip, isBlank and lines improve processing Unicode whitespace and multiline text.','It automatically makes every operation thread-safe.','It requires no version compatibility checks.','It removes the need to test runtime behavior.',0,'Java 8 uses trim/isEmpty or explicit whitespace handling; Java 11+ adds strip/isBlank. Do not assume trim and strip have identical Unicode behavior.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '7d4a0194-18fe-5f08-9606-601f0f5e34a5'::uuid,id,'java17-sealed-domain','Java 17 sealed domain types','A sealed interface constrains permitted implementations. Records model immutable-reference data carriers.',203,'INTERMEDIATE',25,'Java evolution','## Why it matters
A sealed interface constrains permitted implementations. Records model immutable-reference data carriers.

## Real-world use
Represent payment results with known success/failure types.

## Evolution
Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.','Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.','public class Main { sealed interface Payment permits Card {} record Card(int amount) implements Payment {} public static void main(String[] a){System.out.println(new Card(4).amount());}}','4','Explain the before-and-after approaches and modify the sample.','When should this feature be used?','Represent payment results with known success/failure types.','{"title": "Java 17 sealed domain types", "stages": [{"label": "Input", "note": "Represent payment results with known success/failure types."}, {"label": "Java API", "note": "A sealed interface constrains permitted implementations. Records model immutable-reference data carriers."}, {"label": "Output", "note": "4"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO edition_lessons SELECT version,'7d4a0194-18fe-5f08-9606-601f0f5e34a5'::uuid FROM java_editions WHERE version>=17;
INSERT INTO lesson_evolution VALUES('7d4a0194-18fe-5f08-9606-601f0f5e34a5',17,'Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.','Version-specific lesson','public class Main { sealed interface Payment permits Card {} record Card(int amount) implements Payment {} public static void main(String[] a){System.out.println(new Card(4).amount());}}','4');
INSERT INTO lesson_evolution VALUES('7d4a0194-18fe-5f08-9606-601f0f5e34a5',21,'Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.','Version-specific lesson','public class Main { sealed interface Payment permits Card {} record Card(int amount) implements Payment {} public static void main(String[] a){System.out.println(new Card(4).amount());}}','4');
INSERT INTO lesson_evolution VALUES('7d4a0194-18fe-5f08-9606-601f0f5e34a5',25,'Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.','Version-specific lesson','public class Main { sealed interface Payment permits Card {} record Card(int amount) implements Payment {} public static void main(String[] a){System.out.println(new Card(4).amount());}}','4');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES('212993df-0599-54ec-b95a-ad19f7eadd18','7d4a0194-18fe-5f08-9606-601f0f5e34a5',1,'Which statement correctly describes Java 17 sealed domain types?','A sealed interface constrains permitted implementations. Records model immutable-reference data carriers.','It automatically makes every operation thread-safe.','It requires no version compatibility checks.','It removes the need to test runtime behavior.',0,'Before Java 17, use ordinary class/interface hierarchies and factory boundaries; Java 21 can use final pattern switch to dispatch these types.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '6776366f-23d1-55b0-98f0-50678ae89160'::uuid,id,'java25-scoped-values','Java 25 scoped values','ScopedValue provides a bounded dynamic binding for immutable request context, final in Java 25.',204,'INTERMEDIATE',25,'Java evolution','## Why it matters
ScopedValue provides a bounded dynamic binding for immutable request context, final in Java 25.

## Real-world use
Carry tenant or request identifiers through a call chain without leaking global state.

## Evolution
Java 8–21 typically use explicit context parameters or carefully cleaned ThreadLocal. Java 21 preview ScopedValue is not the final Java 25 API.','Java 8–21 typically use explicit context parameters or carefully cleaned ThreadLocal. Java 21 preview ScopedValue is not the final Java 25 API.','public class Main { static final ScopedValue<String> ID=ScopedValue.newInstance(); public static void main(String[] a){ScopedValue.where(ID,"north").run(()->System.out.println(ID.get()));}}','north','Explain the before-and-after approaches and modify the sample.','When should this feature be used?','Carry tenant or request identifiers through a call chain without leaking global state.','{"title": "Java 25 scoped values", "stages": [{"label": "Input", "note": "Carry tenant or request identifiers through a call chain without leaking global state."}, {"label": "Java API", "note": "ScopedValue provides a bounded dynamic binding for immutable request context, final in Java 25."}, {"label": "Output", "note": "north"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO edition_lessons SELECT version,'6776366f-23d1-55b0-98f0-50678ae89160'::uuid FROM java_editions WHERE version>=25;
INSERT INTO lesson_evolution VALUES('6776366f-23d1-55b0-98f0-50678ae89160',25,'Java 8–21 typically use explicit context parameters or carefully cleaned ThreadLocal. Java 21 preview ScopedValue is not the final Java 25 API.','Version-specific lesson','public class Main { static final ScopedValue<String> ID=ScopedValue.newInstance(); public static void main(String[] a){ScopedValue.where(ID,"north").run(()->System.out.println(ID.get()));}}','north');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES('147cf6e4-3527-520d-a2f4-c4fdea94e243','6776366f-23d1-55b0-98f0-50678ae89160',1,'Which statement correctly describes Java 25 scoped values?','ScopedValue provides a bounded dynamic binding for immutable request context, final in Java 25.','It automatically makes every operation thread-safe.','It requires no version compatibility checks.','It removes the need to test runtime behavior.',0,'Java 8–21 typically use explicit context parameters or carefully cleaned ThreadLocal. Java 21 preview ScopedValue is not the final Java 25 API.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '64b9ef48-259e-5543-8c52-bf2bc2ce28eb'::uuid,id,'java25-compact-source','Java 25 compact source files','Compact source files and instance main methods simplify small programs. Conventional public classes remain appropriate for service code.',205,'INTERMEDIATE',25,'Java evolution','## Why it matters
Compact source files and instance main methods simplify small programs. Conventional public classes remain appropriate for service code.

## Real-world use
Use compact examples for exploration and teaching, then organize production services into conventional classes.

## Evolution
Java 8–21 use the conventional public static void main(String[] args) entry point for stable source code. Java 25 supports compact source files.','Java 8–21 use the conventional public static void main(String[] args) entry point for stable source code. Java 25 supports compact source files.','void main() { System.out.println("hello Java 25"); }','hello Java 25','Explain the before-and-after approaches and modify the sample.','When should this feature be used?','Use compact examples for exploration and teaching, then organize production services into conventional classes.','{"title": "Java 25 compact source files", "stages": [{"label": "Input", "note": "Use compact examples for exploration and teaching, then organize production services into conventional classes."}, {"label": "Java API", "note": "Compact source files and instance main methods simplify small programs. Conventional public classes remain appropriate for service code."}, {"label": "Output", "note": "hello Java 25"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO edition_lessons SELECT version,'64b9ef48-259e-5543-8c52-bf2bc2ce28eb'::uuid FROM java_editions WHERE version>=25;
INSERT INTO lesson_evolution VALUES('64b9ef48-259e-5543-8c52-bf2bc2ce28eb',25,'Java 8–21 use the conventional public static void main(String[] args) entry point for stable source code. Java 25 supports compact source files.','Version-specific lesson','void main() { System.out.println("hello Java 25"); }','hello Java 25');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES('27021507-bb38-515c-af87-c47ed4d03d86','64b9ef48-259e-5543-8c52-bf2bc2ce28eb',1,'Which statement correctly describes Java 25 compact source files?','Compact source files and instance main methods simplify small programs. Conventional public classes remain appropriate for service code.','It automatically makes every operation thread-safe.','It requires no version compatibility checks.','It removes the need to test runtime behavior.',0,'Java 8–21 use the conventional public static void main(String[] args) entry point for stable source code. Java 25 supports compact source files.');
INSERT INTO coding_problems VALUES('duplicates',21,'Beginner','Detect duplicate transaction IDs','HashSet','Given an array of transaction IDs, count the distinct IDs which appear more than once. IDs may be negative; an empty array returns 0.','Payment processing: identify replayed transaction keys before reconciling records.','[101, 205, 101, 309, 205] → 2','static int countDuplicates(int[] ids)','import java.util.*;
import java.util.stream.*;

class Solution {
    static int countDuplicates(int[] ids) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Think about whether you have already seen an ID.','Keep one set for all seen IDs and a second set for repeated IDs.','HashSet.add returns false if the item was already present.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static int countDuplicates(int[] ids) {
        Set<Integer> seen = new HashSet<>();
        Set<Integer> repeated = new HashSet<>();
        for (int id : ids) {
            if (!seen.add(id)) repeated.add(id);
        }
        return repeated.size();
    }
}','HashSet tracks uniqueness. The first set recognises repeated keys, and the second ensures each repeated key is counted once.','Expected O(n) time, O(n) space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);int[] x=ints(in);System.out.println(Solution.countDuplicates(x));}}','space-separated integer IDs; empty input means empty array');
INSERT INTO coding_tests VALUES('duplicates',1,'101 205 101 309 205','2',TRUE);
INSERT INTO coding_tests VALUES('duplicates',2,'1 1 1','1',FALSE);
INSERT INTO coding_tests VALUES('duplicates',3,'','0',FALSE);
INSERT INTO coding_problems VALUES('inventory',21,'Beginner','Merge inventory updates','HashMap','Given equally sized SKU and quantity arrays, return the total quantity associated with a requested SKU. Missing SKU returns 0. Assume non-null keys and no integer overflow.','E-commerce inventory consolidation: combine updates from different warehouses.','keys = ["A","B","A"], amounts = [3,2,4], sku = "A" → 7','static int quantity(String[] keys, int[] amounts, String sku)','import java.util.*;
import java.util.stream.*;

class Solution {
    static int quantity(String[] keys, int[] amounts, String sku) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['One key may occur multiple times. Use a structure that can associate keys with quantities.','Maintain a running total per SKU.','Map.merge combines a value with a previous value, while getOrDefault handles missing keys.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static int quantity(String[] keys, int[] amounts, String sku) {
        Map<String, Integer> totals = new HashMap<>();
        for (int i = 0; i < keys.length; i++) {
            totals.merge(keys[i], amounts[i], Integer::sum);
        }
        return totals.getOrDefault(sku, 0);
    }
}','merge inserts a missing key or combines its old quantity with the new quantity. Finally retrieve the total for the desired SKU.','Expected O(n) time, O(k) space for k distinct SKUs.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);String[] k=in.nextLine().split(" ");int[] a=ints(in);String sku=in.nextLine();System.out.println(Solution.quantity(k,a,sku));}}','SKU line; quantity line; requested SKU line');
INSERT INTO coding_tests VALUES('inventory',1,'A B A
3 2 4
A','7',TRUE);
INSERT INTO coding_tests VALUES('inventory',2,'B B
1 9
B','10',FALSE);
INSERT INTO coding_tests VALUES('inventory',3,'A
1
Z','0',FALSE);
INSERT INTO coding_problems VALUES('record-patterns',21,'Intermediate','Calculate delivery costs','Record patterns','A list holds boxed Parcel(weight) records, positive integer weights, or unrelated values. Sum the weights of Parcel records only. The Parcel record is provided in the starter.','Dispatch and warehouse systems: safely unpack typed events.','[new Parcel(3), "skip", new Parcel(5)] → 8','static int parcelWeight(List<Object> events)','import java.util.*;
import java.util.stream.*;
record Parcel(int weight) {}

class Solution {
    static int parcelWeight(List<Object> events) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Filter by type rather than casting every object.','Java 21 record patterns can destructure records.','Try event instanceof Parcel(int weight).'],'import java.util.*;
import java.util.stream.*;
record Parcel(int weight) {}

class Solution {
    static int parcelWeight(List<Object> events) {
        int sum = 0;
        for (Object event : events) {
            if (event instanceof Parcel(int weight)) sum += weight;
        }
        return sum;
    }
}','A record pattern tests the type and binds its component in one step, avoiding a manual cast.','O(n) time, O(1) auxiliary space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<Object> x=new ArrayList<>();while(in.hasNext()){String t=in.next();x.add(t.startsWith("p:")?new Parcel(Integer.parseInt(t.substring(2))):t);}System.out.println(Solution.parcelWeight(x));}}','tokens: p:<weight> for parcel, others ignored');
INSERT INTO coding_tests VALUES('record-patterns',1,'p:3 skip p:5','8',TRUE);
INSERT INTO coding_tests VALUES('record-patterns',2,'skip','0',FALSE);
INSERT INTO coding_tests VALUES('record-patterns',3,'p:8 p:9','17',FALSE);
INSERT INTO coding_problems VALUES('virtual',21,'Advanced','Bound concurrent service calls','Virtual threads','Given non-null Callable<Integer> tasks, execute them using virtual threads and sum their results in input order. Allow at most two tasks inside call() at any moment. Propagate failures; assume tasks eventually finish.','Backend aggregation: use lightweight threads while protecting a downstream service.','tasks returning [2, 3, 4] → 9; at most 2 active calls','static int aggregate(List<Callable<Integer>> calls) throws Exception','import java.util.*;
import java.util.stream.*;
import java.util.concurrent.*;

class Solution {
    static int aggregate(List<Callable<Integer>> calls) throws Exception {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Virtual threads allow blocking I/O without manually managing a large platform-thread pool.','Limit downstream work with a semaphore and always release permits in finally.','Submit callables to a virtual-thread-per-task executor; get results from futures.'],'import java.util.*;
import java.util.stream.*;
import java.util.concurrent.*;

class Solution {
    static int aggregate(List<Callable<Integer>> calls) throws Exception {
        Semaphore permits = new Semaphore(2);
        try (var pool = Executors.newVirtualThreadPerTaskExecutor()) {
            List<Future<Integer>> results = new ArrayList<>();
            for (var call : calls) {
                results.add(pool.submit(() -> {
                    permits.acquire();
                    try { return call.call(); }
                    finally { permits.release(); }
                }));
            }
            int sum = 0;
            for (var result : results) sum += result.get();
            return sum;
        }
    }
}','Each task acquires a permit before entering the downstream call and releases it on exit even if the call fails. The executor closes after its tasks terminate. Production code also needs deadlines/cancellation.','O(n) work plus task costs; O(n) futures; concurrency bounded to 2 calls.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<java.util.concurrent.Callable<Integer>> x=new ArrayList<>();for(int n:ints(in))x.add(()->n);System.out.println(Solution.aggregate(x));}}','space-separated integer results; tasks are constructed by the harness');
INSERT INTO coding_tests VALUES('virtual',1,'2 3 4','9',TRUE);
INSERT INTO coding_tests VALUES('virtual',2,'1','1',FALSE);
INSERT INTO coding_tests VALUES('virtual',3,'','0',FALSE);
INSERT INTO coding_problems VALUES('streams',8,'Beginner','Summarize positive order totals','Streams','Return the sum of strictly positive integer totals. Treat zero and negatives as excluded; assume no overflow.','Order reporting: remove reversals and zero-value transactions.','[5,-3,0,7] → 12','static int positiveTotal(List<Integer> amounts)','import java.util.*;
import java.util.stream.*;

class Solution {
    static int positiveTotal(List<Integer> amounts) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Which totals should be included?','Use a stream filter.','Use mapToInt before sum.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static int positiveTotal(List<Integer> amounts) {
        return amounts.stream().filter(x -> x > 0).mapToInt(Integer::intValue).sum();
    }
}','Filtering retains positive values; mapToInt converts boxes to primitive ints and sum aggregates.','O(n) time, O(1) auxiliary space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<Integer> x=new ArrayList<>();for(int n:ints(in))x.add(n);System.out.println(Solution.positiveTotal(x));}}','space-separated integers');
INSERT INTO coding_tests VALUES('streams',1,'5 -3 0 7','12',TRUE);
INSERT INTO coding_tests VALUES('streams',2,'-1 -2','0',FALSE);
INSERT INTO coding_tests VALUES('streams',3,'2 3','5',FALSE);
INSERT INTO coding_problems VALUES('grouping',8,'Intermediate','Group orders by first letter','Collectors','Given a list of nonempty order codes, return frequency by uppercase first character.','Build a report on order code prefixes.','["A1","b3","A2"] → {A=2, B=1}','static Map<Character, Long> report(List<String> codes)','import java.util.*;
import java.util.stream.*;

class Solution {
    static Map<Character, Long> report(List<String> codes) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Extract a category from each code.','Collectors.groupingBy can create one group per category.','Use counting() as the downstream collector.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static Map<Character, Long> report(List<String> codes) {
        return codes.stream().collect(Collectors.groupingBy(
            x -> Character.toUpperCase(x.charAt(0)), Collectors.counting()));
    }
}','groupingBy extracts a key and counting aggregates the occurrences without collecting every group into lists.','Expected O(n) time, O(k) space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<String> x=new ArrayList<>();while(in.hasNext())x.add(in.next());System.out.println(new TreeMap<>(Solution.report(x)));}}','space-separated codes; output sorted by key');
INSERT INTO coding_tests VALUES('grouping',1,'A1 b3 A2','{A=2, B=1}',TRUE);
INSERT INTO coding_tests VALUES('grouping',2,'c1 c2 A','{A=1, C=2}',FALSE);
INSERT INTO coding_tests VALUES('grouping',3,'','{}',FALSE);
INSERT INTO coding_problems VALUES('future8',8,'Advanced','Combine independent service responses','CompletableFuture','Combine two CompletableFuture<Integer> results into a future containing their sum. Do not call get or join in the method.','Service integration: compose asynchronous results without blocking the caller.','completedFuture(4), completedFuture(9) → future of 13','static CompletableFuture<Integer> sum(CompletableFuture<Integer> a, CompletableFuture<Integer> b)','import java.util.*;
import java.util.stream.*;
import java.util.concurrent.*;

class Solution {
    static CompletableFuture<Integer> sum(CompletableFuture<Integer> a, CompletableFuture<Integer> b) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Do not block to extract the input values.','A combined stage can depend on two futures.','thenCombine accepts another future and a BiFunction.'],'import java.util.*;
import java.util.stream.*;
import java.util.concurrent.*;

class Solution {
    static CompletableFuture<Integer> sum(CompletableFuture<Integer> a, CompletableFuture<Integer> b) {
        return a.thenCombine(b, Integer::sum);
    }
}','thenCombine completes when both inputs complete successfully and propagates exceptional completion.','O(1) stage setup, completion depends on the inputs.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);int a=in.nextInt(),b=in.nextInt();System.out.println(Solution.sum(java.util.concurrent.CompletableFuture.completedFuture(a),java.util.concurrent.CompletableFuture.completedFuture(b)).get());}}','two space-separated integers');
INSERT INTO coding_tests VALUES('future8',1,'4 9','13',TRUE);
INSERT INTO coding_tests VALUES('future8',2,'-3 1','-2',FALSE);
INSERT INTO coding_tests VALUES('future8',3,'0 0','0',FALSE);
INSERT INTO coding_problems VALUES('strip11',11,'Beginner','Clean imported customer names','String.strip','Trim Unicode whitespace according to String.strip, discard blank names, and keep the original order. Inputs are non-null.','Clean customer profile imports before validation.','["  Ada ", "   ", " Bob"] → ["Ada","Bob"]','static List<String> clean(List<String> names)','import java.util.*;
import java.util.stream.*;

class Solution {
    static List<String> clean(List<String> names) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Trim each name before assessing it.','String.strip and isBlank were introduced in Java 11.','Combine map, filter and collect.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static List<String> clean(List<String> names) {
        return names.stream().map(String::strip).filter(s -> !s.isBlank()).collect(Collectors.toList());
    }
}','strip uses Java whitespace classification, unlike the older trim method. isBlank detects empty or whitespace-only strings.','O(total characters) time plus output storage.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<String> x=new ArrayList<>();while(in.hasNextLine())x.add(in.nextLine());System.out.println(Solution.clean(x));}}','one name per line; output Java list');
INSERT INTO coding_tests VALUES('strip11',1,'  Ada 
   
 Bob','[Ada, Bob]',TRUE);
INSERT INTO coding_tests VALUES('strip11',2,'   ','[]',FALSE);
INSERT INTO coding_tests VALUES('strip11',3,' A 
 B ','[A, B]',FALSE);
INSERT INTO coding_problems VALUES('lines11',11,'Intermediate','Count error lines in logs','String.lines','Return the number of lines beginning with ERROR: after stripping leading/trailing Java whitespace.','Log analysis: count failed service operations.','"INFO: ok\n ERROR: timeout\nERROR: fail" → 2','static long errors(String log)','import java.util.*;
import java.util.stream.*;

class Solution {
    static long errors(String log) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Do not split on only one kind of newline.','String.lines returns a stream of lines.','Strip each line, filter the prefix, count matches.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static long errors(String log) {
        return log.lines().map(String::strip).filter(s -> s.startsWith("ERROR:")).count();
    }
}','lines handles common line terminators and returns a stream. Filter on the prefix after stripping.','O(log length) time, stream processes lines incrementally.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);StringBuilder b=new StringBuilder();while(in.hasNextLine())b.append(in.nextLine()).append("\n");System.out.println(Solution.errors(b.toString()));}}','multiline log');
INSERT INTO coding_tests VALUES('lines11',1,'INFO: ok
 ERROR: timeout
ERROR: fail','2',TRUE);
INSERT INTO coding_tests VALUES('lines11',2,'INFO: ok','0',FALSE);
INSERT INTO coding_tests VALUES('lines11',3,'  ERROR: x','1',FALSE);
INSERT INTO coding_problems VALUES('optional11',11,'Advanced','Select an available service endpoint','Optional.or','Use three non-null Optional<String> values. Return the first present value, or throw NoSuchElementException if all are empty. Prefer lazy Optional composition.','Fallback configuration: primary, secondary and default service route.','empty, of("backup"), of("default") → "backup"','static String choose(Optional<String> primary, Optional<String> backup, Optional<String> fallback)','import java.util.*;
import java.util.stream.*;

class Solution {
    static String choose(Optional<String> primary, Optional<String> backup, Optional<String> fallback) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['An optional represents presence or absence.','Optional.or invokes the supplier only when empty.','Chain or and terminate with orElseThrow.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static String choose(Optional<String> primary, Optional<String> backup, Optional<String> fallback) {
        return primary.or(() -> backup).or(() -> fallback).orElseThrow();
    }
}','Each supplier is evaluated only if the preceding Optional is empty. The no-argument orElseThrow is available in Java 10+.','O(1) time and auxiliary space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);Optional<String> a=opt(in.next()),b=opt(in.next()),c=opt(in.next());try{System.out.println(Solution.choose(a,b,c));}catch(NoSuchElementException e){System.out.println("missing");}}}','three space-separated tokens; - means absent');
INSERT INTO coding_tests VALUES('optional11',1,'- backup default','backup',TRUE);
INSERT INTO coding_tests VALUES('optional11',2,'a b c','a',FALSE);
INSERT INTO coding_tests VALUES('optional11',3,'- - -','missing',FALSE);
INSERT INTO coding_problems VALUES('records17',17,'Beginner','Calculate invoice totals','Records','Given immutable Line(price, qty) records, calculate their total price times quantity. Assume nonnegative integers and no overflow.','Model and sum invoice line items.','[new Line(3,2), new Line(4,1)] → 10','static int invoice(List<Line> lines)','import java.util.*;
import java.util.stream.*;
record Line(int price, int qty) {}

class Solution {
    static int invoice(List<Line> lines) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['A record generates component accessors.','Multiply price by quantity for each line.','mapToInt followed by sum.'],'import java.util.*;
import java.util.stream.*;
record Line(int price, int qty) {}

class Solution {
    static int invoice(List<Line> lines) {
        return lines.stream().mapToInt(l -> l.price() * l.qty()).sum();
    }
}','Records give concise transparent data carriers. Accessors expose the components without mutable setters.','O(n) time, O(1) auxiliary space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<Line> x=new ArrayList<>();while(in.hasNext()){String[] t=in.next().split(":");x.add(new Line(Integer.parseInt(t[0]),Integer.parseInt(t[1])));}System.out.println(Solution.invoice(x));}}','space-separated price:quantity pairs');
INSERT INTO coding_tests VALUES('records17',1,'3:2 4:1','10',TRUE);
INSERT INTO coding_tests VALUES('records17',2,'2:0','0',FALSE);
INSERT INTO coding_tests VALUES('records17',3,'10:2','20',FALSE);
INSERT INTO coding_problems VALUES('sealed17',17,'Intermediate','Route known payment events','Sealed types','Payment is a sealed interface with Card and Wire implementations. Return "card" for Card and "wire" for Wire. Reject null.','Restrict domain events to known types.','new Card() → "card"','static String route(Payment payment)','import java.util.*;
import java.util.stream.*;
sealed interface Payment permits Card, Wire {}
final class Card implements Payment {}
final class Wire implements Payment {}

class Solution {
    static String route(Payment payment) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Sealed types restrict the set of implementations.','Use instanceof checks compatible with Java 17.','Avoid pattern switch, which was not final in Java 17.'],'import java.util.*;
import java.util.stream.*;
sealed interface Payment permits Card, Wire {}
final class Card implements Payment {}
final class Wire implements Payment {}

class Solution {
    static String route(Payment payment) {
        Objects.requireNonNull(payment);
        if (payment instanceof Card) return "card";
        if (payment instanceof Wire) return "wire";
        throw new IllegalArgumentException("Unsupported type");
    }
}','The sealed interface defines the allowed implementations; type tests route the known payment event types.','O(1) time and space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);System.out.println(Solution.route(in.next().equals("card")?new Card():new Wire()));}}','card or wire');
INSERT INTO coding_tests VALUES('sealed17',1,'card','card',TRUE);
INSERT INTO coding_tests VALUES('sealed17',2,'wire','wire',FALSE);
INSERT INTO coding_problems VALUES('hex17',17,'Advanced','Encode a binary audit token','HexFormat','Convert a byte array to lowercase hexadecimal and back, returning true if the decoded bytes equal the original. Use the Java 17 HexFormat API.','Audit identifiers: create a readable reversible representation of binary data.','[0,15,-1] → true (encoded "000fff")','static boolean roundTrip(byte[] token)','import java.util.*;
import java.util.stream.*;

class Solution {
    static boolean roundTrip(byte[] token) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Use a standard conversion rather than hand-written nibble arithmetic.','HexFormat is available in Java 17.','Array equality requires Arrays.equals, not ==.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static boolean roundTrip(byte[] token) {
        HexFormat format = HexFormat.of();
        String encoded = format.formatHex(token);
        byte[] decoded = format.parseHex(encoded);
        return Arrays.equals(token, decoded);
    }
}','HexFormat encodes every byte as two hex digits; parseHex reverses this representation. Arrays.equals compares contents.','O(n) time and space.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);int[] x=ints(in);byte[] b=new byte[x.length];for(int i=0;i<x.length;i++)b[i]=(byte)x[i];System.out.println(Solution.roundTrip(b));}}','space-separated signed bytes');
INSERT INTO coding_tests VALUES('hex17',1,'0 15 -1','true',TRUE);
INSERT INTO coding_tests VALUES('hex17',2,'127 -128','true',FALSE);
INSERT INTO coding_tests VALUES('hex17',3,'','true',FALSE);
INSERT INTO coding_problems VALUES('normalize25',25,'Beginner','Normalize request labels','Strings / collections','Normalize non-null labels by trimming Java whitespace and lowercasing with Locale.ROOT. Remove duplicates, retaining first occurrence.','Normalize service labels consistently across locales.','["  API ","api","DB"] → ["api","db"]','static List<String> normalize(List<String> labels)','import java.util.*;
import java.util.stream.*;

class Solution {
    static List<String> normalize(List<String> labels) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['Normalize case independent of the system locale.','Apply distinct after normalization.','Stream.toList is compatible with Java 25.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static List<String> normalize(List<String> labels) {
        return labels.stream().map(String::strip).map(s -> s.toLowerCase(Locale.ROOT)).distinct().toList();
    }
}','This exercise uses standard APIs supported by Java 25, rather than introducing a new Java 25 feature. distinct retains encounter order for ordered streams.','Expected O(n) operations plus string processing and O(k) memory.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);List<String> x=new ArrayList<>();while(in.hasNextLine())x.add(in.nextLine());System.out.println(Solution.normalize(x));}}','one label per line; Java list output');
INSERT INTO coding_tests VALUES('normalize25',1,' API 
api
DB','[api, db]',TRUE);
INSERT INTO coding_tests VALUES('normalize25',2,' A
 B 
a','[a, b]',FALSE);
INSERT INTO coding_tests VALUES('normalize25',3,'','[]',FALSE);
INSERT INTO coding_problems VALUES('scoped25',25,'Intermediate','Read request metadata within a scope','ScopedValue','Execute a non-null Supplier<String> with a supplied tenant ID bound to TENANT. The supplier may read TENANT.get(). Return its result.','Request-scoped data without passing tenant context down every call.','tenant="north", supplier=TENANT::get → "north"','static String runForTenant(String tenant, java.util.function.Supplier<String> action)','import java.util.*;
import java.util.stream.*;

class Solution {
    static final ScopedValue<String> TENANT = ScopedValue.newInstance();
    static String runForTenant(String tenant, java.util.function.Supplier<String> action) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['A scoped value has a bounded dynamic scope.','ScopedValue.where binds a key to a value.','Use call with a method reference to execute and return the supplier result.'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static final ScopedValue<String> TENANT = ScopedValue.newInstance();
    static String runForTenant(String tenant, java.util.function.Supplier<String> action) {
        return ScopedValue.where(TENANT, tenant).call(action::get);
    }
}','ScopedValue is final in Java 25. The binding exists during call and is restored after it completes; this is not a global mutable variable.','O(1) binding overhead plus the supplied action cost.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);System.out.println(Solution.runForTenant(in.next(),Solution.TENANT::get));}}','one tenant token');
INSERT INTO coding_tests VALUES('scoped25',1,'north','north',TRUE);
INSERT INTO coding_tests VALUES('scoped25',2,'west','west',FALSE);
INSERT INTO coding_problems VALUES('scope25nest',25,'Advanced','Isolate nested tenant contexts','ScopedValue','Bind an outer tenant, execute a nested tenant binding and return "outer/inner/outer" using TENANT.get() at each point. Values are non-null.','Multi-tenant services: prove a nested operation does not leak request context.','outer="north", inner="south" → "north/south/north"','static String nested(String outer, String inner)','import java.util.*;
import java.util.stream.*;

class Solution {
    static final ScopedValue<String> TENANT = ScopedValue.newInstance();
    static String nested(String outer, String inner) {
        // Write your implementation here
        throw new UnsupportedOperationException("TODO");
    }
}',ARRAY['A nested scoped binding temporarily shadows the outer binding.','Read the outer value before and after the nested call.','Use ScopedValue.where(TENANT, inner).call(TENANT::get).'],'import java.util.*;
import java.util.stream.*;

class Solution {
    static final ScopedValue<String> TENANT = ScopedValue.newInstance();
    static String nested(String outer, String inner) {
        return ScopedValue.where(TENANT, outer).call(() -> {
            String before = TENANT.get();
            String inside = ScopedValue.where(TENANT, inner).call(TENANT::get);
            return before + "/" + inside + "/" + TENANT.get();
        });
    }
}','The inner call shadows the outer binding only during its dynamic extent. On return, TENANT.get again reads the outer value. Validate with a Java 25 runtime before publication.','O(1) operations plus output string size.','
public class Main { static int[] ints(Scanner in){String line=in.hasNextLine()?in.nextLine().trim():"";return line.isEmpty()?new int[0]:Arrays.stream(line.split("\\s+")).mapToInt(Integer::parseInt).toArray();} static Optional<String> opt(String s){return s.equals("-")?Optional.empty():Optional.of(s);} public static void main(String[] args)throws Exception{Scanner in=new Scanner(System.in);System.out.println(Solution.nested(in.next(),in.next()));}}','two space-separated tenant tokens');
INSERT INTO coding_tests VALUES('scope25nest',1,'north south','north/south/north',TRUE);
INSERT INTO coding_tests VALUES('scope25nest',2,'x y','x/y/x',FALSE);
