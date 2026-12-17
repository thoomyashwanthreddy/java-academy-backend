-- Java 21 curriculum v3: additive curriculum and visual explanations.
ALTER TABLE lessons ADD COLUMN diagram jsonb;
UPDATE lessons SET diagram='{"title": "From source to running program", "stages": [{"label": "Source", "note": "Main.java contains Java statements"}, {"label": "javac", "note": "compiles source into bytecode"}, {"label": "Class loader", "note": "finds and loads classes"}, {"label": "JVM", "note": "verifies and executes bytecode"}, {"label": "Output", "note": "program writes to console"}]}'::jsonb WHERE slug='java-basics';
UPDATE lessons SET diagram='{"title": "Values and references", "stages": [{"label": "Primitive", "note": "stores a scalar value"}, {"label": "Copy", "note": "assignment copies that value"}, {"label": "Reference", "note": "identifies an object"}, {"label": "Heap object", "note": "may be shared by two references"}]}'::jsonb WHERE slug='java-types';
UPDATE lessons SET diagram='{"title": "Choose and repeat", "stages": [{"label": "Condition", "note": "evaluate boolean expression"}, {"label": "Branch", "note": "choose matching code path"}, {"label": "Loop", "note": "repeat while condition permits"}, {"label": "Exit", "note": "continue after the block"}]}'::jsonb WHERE slug='control-flow';
UPDATE lessons SET diagram='{"title": "Method call and value passing", "stages": [{"label": "Caller", "note": "evaluates argument expressions"}, {"label": "Stack frame", "note": "parameters receive copied values"}, {"label": "Method", "note": "executes statements"}, {"label": "Return", "note": "delivers result to caller"}]}'::jsonb WHERE slug='methods';
UPDATE lessons SET diagram='{"title": "Object composition and polymorphism", "stages": [{"label": "Interface", "note": "defines behavior contract"}, {"label": "Implementation A", "note": "fulfills contract"}, {"label": "Implementation B", "note": "fulfills same contract"}, {"label": "Caller", "note": "invokes behavior through interface"}]}'::jsonb WHERE slug='oop';
UPDATE lessons SET diagram='{"title": "Propagation and cleanup", "stages": [{"label": "Try", "note": "perform operation"}, {"label": "Throw", "note": "signal failure"}, {"label": "Catch", "note": "handle matching exception"}, {"label": "Finally", "note": "execute cleanup"}]}'::jsonb WHERE slug='exceptions';
UPDATE lessons SET diagram='{"title": "Resource lifetime", "stages": [{"label": "Path", "note": "identify file"}, {"label": "Open", "note": "acquire reader or stream"}, {"label": "Read/write", "note": "process file content"}, {"label": "Close", "note": "try-with-resources releases handle"}]}'::jsonb WHERE slug='file-io';
UPDATE lessons SET diagram='{"title": "Immutable text changes", "stages": [{"label": "String", "note": "original value"}, {"label": "Operation", "note": "concatenate or transform"}, {"label": "New value", "note": "result may be new string"}, {"label": "Original", "note": "unchanged"}]}'::jsonb WHERE slug='strings';
UPDATE lessons SET diagram='{"title": "Hash-based lookup", "stages": [{"label": "Key", "note": "compute hashCode"}, {"label": "Bucket", "note": "select candidate bucket"}, {"label": "Equality", "note": "compare candidate keys"}, {"label": "Value", "note": "return matching mapping"}]}'::jsonb WHERE slug='collections';
UPDATE lessons SET diagram='{"title": "Type-safe modeling", "stages": [{"label": "Generic type", "note": "constrain allowed values"}, {"label": "Enum", "note": "fixed domain choices"}, {"label": "Record", "note": "data carrier"}, {"label": "Compiler", "note": "checks type usage"}]}'::jsonb WHERE slug='generics-enums-records';
UPDATE lessons SET diagram='{"title": "Lazy pipeline", "stages": [{"label": "Source", "note": "collection or generator"}, {"label": "Filter", "note": "keep matching elements"}, {"label": "Map", "note": "transform elements"}, {"label": "Terminal", "note": "execute and collect or reduce"}]}'::jsonb WHERE slug='streams-lambdas';
UPDATE lessons SET diagram='{"title": "Concurrent execution", "stages": [{"label": "Thread A", "note": "starts task"}, {"label": "Thread B", "note": "starts another"}, {"label": "Shared state", "note": "synchronize access"}, {"label": "Join", "note": "wait for task completion"}]}'::jsonb WHERE slug='threads';
UPDATE lessons SET diagram='{"title": "Dependency injection", "stages": [{"label": "Application context", "note": "discovers beans"}, {"label": "Constructor", "note": "declares dependencies"}, {"label": "Container", "note": "resolves and injects bean"}, {"label": "Service", "note": "operates using injected dependency"}]}'::jsonb WHERE slug='spring-di';
UPDATE lessons SET diagram='{"title": "Request-response contract", "stages": [{"label": "Client", "note": "method, URI, headers, body"}, {"label": "Router", "note": "map to resource handler"}, {"label": "Service", "note": "validate and process"}, {"label": "Response", "note": "status, headers, representation"}]}'::jsonb WHERE slug='http-rest';
UPDATE lessons SET diagram='{"title": "Persistence lifecycle", "stages": [{"label": "Transient", "note": "new entity"}, {"label": "Managed", "note": "associated with context"}, {"label": "Flush", "note": "synchronize changes to database"}, {"label": "Commit", "note": "finalize transaction"}]}'::jsonb WHERE slug='jpa-transactions';
UPDATE lessons SET diagram='{"title": "Relational lookup", "stages": [{"label": "Table A", "note": "primary key"}, {"label": "Table B", "note": "foreign key"}, {"label": "Join", "note": "match related rows"}, {"label": "Result", "note": "project selected columns"}]}'::jsonb WHERE slug='sql-relations';
UPDATE lessons SET diagram='{"title": "Asynchronous delivery", "stages": [{"label": "Producer", "note": "publish event"}, {"label": "Broker", "note": "persist or route event"}, {"label": "Consumer", "note": "handle delivery"}, {"label": "Ack", "note": "record successful handling"}]}'::jsonb WHERE slug='events';
UPDATE lessons SET diagram='{"title": "Continuous integration", "stages": [{"label": "Commit", "note": "change source"}, {"label": "Build", "note": "compile and resolve dependencies"}, {"label": "Test", "note": "execute checks"}, {"label": "Artifact", "note": "package verified output"}]}'::jsonb WHERE slug='maven-ci';
UPDATE lessons SET diagram='{"title": "Container deployment", "stages": [{"label": "Dockerfile", "note": "declare image build"}, {"label": "Image", "note": "packaged filesystem"}, {"label": "Container", "note": "run image with runtime settings"}, {"label": "Orchestrator", "note": "reconcile desired instances"}]}'::jsonb WHERE slug='docker';
UPDATE lessons SET diagram='{"title": "Cloud service boundaries", "stages": [{"label": "Client", "note": "invoke endpoint"}, {"label": "Compute", "note": "execute application"}, {"label": "Data store", "note": "persistent state"}, {"label": "IAM/monitoring", "note": "access and signals"}]}'::jsonb WHERE slug='aws-foundations';
UPDATE lessons SET diagram='{"title": "Strategy dispatch", "stages": [{"label": "Caller", "note": "chooses behavior"}, {"label": "Strategy interface", "note": "stable contract"}, {"label": "Concrete strategy", "note": "executes chosen policy"}, {"label": "Result", "note": "returned to caller"}]}'::jsonb WHERE slug='strategy-design';
UPDATE lessons SET diagram='{"title": "Verify and observe", "stages": [{"label": "Unit test", "note": "isolate behavior"}, {"label": "Integration test", "note": "verify collaborations"}, {"label": "Runtime signals", "note": "metrics/logs/traces"}, {"label": "Diagnosis", "note": "correlate evidence"}]}'::jsonb WHERE slug='test-observe';
UPDATE lessons SET diagram='{"title": "Externalized configuration", "stages": [{"label": "Default config", "note": "packaged values"}, {"label": "Environment", "note": "override by deployment"}, {"label": "Binder", "note": "map and validate typed settings"}, {"label": "Bean", "note": "receives configuration"}]}'::jsonb WHERE slug='spring-configuration';
UPDATE lessons SET diagram='{"title": "Bean lifecycle", "stages": [{"label": "Definition", "note": "register bean metadata"}, {"label": "Instantiate", "note": "create dependencies"}, {"label": "Initialize", "note": "callbacks and processors"}, {"label": "Use", "note": "service requests"}, {"label": "Destroy", "note": "shutdown callback"}]}'::jsonb WHERE slug='spring-bean-lifecycle';
UPDATE lessons SET diagram='{"title": "Spring MVC request flow", "stages": [{"label": "DispatcherServlet", "note": "receives request"}, {"label": "HandlerMapping", "note": "select controller"}, {"label": "Controller", "note": "bind and validate input"}, {"label": "Service", "note": "business use case"}, {"label": "Converter", "note": "serialize response"}]}'::jsonb WHERE slug='spring-web-mvc';
UPDATE lessons SET diagram='{"title": "Validation and error mapping", "stages": [{"label": "DTO", "note": "incoming fields"}, {"label": "Bean validation", "note": "enforce constraints"}, {"label": "Controller advice", "note": "handle failure"}, {"label": "Problem response", "note": "safe client-facing detail"}]}'::jsonb WHERE slug='spring-validation-errors';
UPDATE lessons SET diagram='{"title": "Authentication and authorization", "stages": [{"label": "Request", "note": "credentials or token"}, {"label": "Security filter", "note": "authenticate"}, {"label": "Security context", "note": "principal"}, {"label": "Authorization", "note": "evaluate permissions"}, {"label": "Handler", "note": "only permitted access"}]}'::jsonb WHERE slug='spring-security';
UPDATE lessons SET diagram='{"title": "Spring test levels", "stages": [{"label": "Unit", "note": "test isolated code"}, {"label": "Slice", "note": "configure selected framework layer"}, {"label": "Integration", "note": "load collaborating components"}, {"label": "Assertions", "note": "verify behavior"}]}'::jsonb WHERE slug='spring-testing';
UPDATE lessons SET diagram='{"title": "Operational health", "stages": [{"label": "Application", "note": "emit metrics and health"}, {"label": "Actuator", "note": "expose configured endpoints"}, {"label": "Monitor", "note": "collect signals"}, {"label": "Alert", "note": "notify owner"}]}'::jsonb WHERE slug='spring-actuator';
UPDATE lessons SET diagram='{"title": "Resource-oriented API", "stages": [{"label": "Resource", "note": "stable noun and identifier"}, {"label": "HTTP method", "note": "intended operation"}, {"label": "Handler", "note": "execute use case"}, {"label": "Status/representation", "note": "communicate outcome"}]}'::jsonb WHERE slug='rest-resource-design';
UPDATE lessons SET diagram='{"title": "DTO boundary", "stages": [{"label": "JSON", "note": "client payload"}, {"label": "Request DTO", "note": "validate allowed fields"}, {"label": "Domain", "note": "enforce invariants"}, {"label": "Response DTO", "note": "expose safe representation"}]}'::jsonb WHERE slug='rest-dto-contracts';
UPDATE lessons SET diagram='{"title": "Page navigation", "stages": [{"label": "Client", "note": "limit and cursor/page"}, {"label": "Query", "note": "deterministic ordering"}, {"label": "Slice", "note": "fetch bounded results"}, {"label": "Metadata", "note": "next cursor or page"}]}'::jsonb WHERE slug='rest-pagination';
UPDATE lessons SET diagram='{"title": "API error contract", "stages": [{"label": "Request", "note": "invalid operation"}, {"label": "Domain", "note": "typed failure"}, {"label": "Exception mapper", "note": "choose status"}, {"label": "Problem body", "note": "safe actionable error"}]}'::jsonb WHERE slug='rest-errors';
UPDATE lessons SET diagram='{"title": "Safe repeat handling", "stages": [{"label": "Request", "note": "idempotency key"}, {"label": "Store", "note": "check existing operation"}, {"label": "Execute", "note": "only when new"}, {"label": "Repeat", "note": "reuse recorded result"}]}'::jsonb WHERE slug='rest-idempotency';
UPDATE lessons SET diagram='{"title": "API test flow", "stages": [{"label": "Fixture", "note": "controlled state"}, {"label": "HTTP", "note": "submit real request"}, {"label": "Assert", "note": "status and response"}, {"label": "Verify", "note": "resulting state"}]}'::jsonb WHERE slug='rest-api-testing';
UPDATE lessons SET diagram='{"title": "Conditional HTTP requests", "stages": [{"label": "GET", "note": "resource request"}, {"label": "Response", "note": "ETag and cache policy"}, {"label": "Conditional GET", "note": "If-None-Match"}, {"label": "Validate", "note": "304 or fresh body"}]}'::jsonb WHERE slug='rest-caching';
UPDATE lessons SET diagram='{"title": "Entity/table mapping", "stages": [{"label": "Domain entity", "note": "persistent fields"}, {"label": "Identifier", "note": "primary key"}, {"label": "ORM mapping", "note": "translate field values"}, {"label": "Table", "note": "rows and constraints"}]}'::jsonb WHERE slug='jpa-entity-mapping';
UPDATE lessons SET diagram='{"title": "Owning and inverse sides", "stages": [{"label": "Parent", "note": "domain association"}, {"label": "Child", "note": "owning foreign key"}, {"label": "ORM", "note": "map both sides"}, {"label": "Database", "note": "enforce relation"}]}'::jsonb WHERE slug='jpa-relationships';
UPDATE lessons SET diagram='{"title": "N+1 query pattern", "stages": [{"label": "Root query", "note": "fetch parent list"}, {"label": "Lazy access", "note": "trigger child query per parent"}, {"label": "Fetch plan", "note": "join or batch where suitable"}, {"label": "Result", "note": "bounded query count"}]}'::jsonb WHERE slug='jpa-fetching-nplusone';
UPDATE lessons SET diagram='{"title": "Transaction boundary", "stages": [{"label": "Service", "note": "begin transaction"}, {"label": "Repository", "note": "managed data access"}, {"label": "Flush/commit", "note": "persist valid changes"}, {"label": "Rollback", "note": "on configured failure"}]}'::jsonb WHERE slug='jpa-transaction-boundaries';
UPDATE lessons SET diagram='{"title": "Query execution", "stages": [{"label": "Repository", "note": "typed query"}, {"label": "Parameters", "note": "bind inputs"}, {"label": "ORM", "note": "translate or execute SQL"}, {"label": "Result", "note": "DTO or entity"}]}'::jsonb WHERE slug='jpa-queries';
UPDATE lessons SET diagram='{"title": "Optimistic conflict handling", "stages": [{"label": "Reader A", "note": "version 1"}, {"label": "Reader B", "note": "version 1"}, {"label": "Update A", "note": "increments version"}, {"label": "Update B", "note": "version mismatch, conflict"}]}'::jsonb WHERE slug='jpa-locking';
UPDATE lessons SET diagram='{"title": "Safe schema and performance change", "stages": [{"label": "Measure", "note": "query plan and latency"}, {"label": "Migration", "note": "additive compatible schema"}, {"label": "Backfill", "note": "controlled batches"}, {"label": "Validate", "note": "constraints and regression checks"}]}'::jsonb WHERE slug='jpa-performance-migrations';
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'c62d16e6-ce71-5d41-8fb9-cfd2498a2101'::uuid,id,'functional-interfaces', 'Functional interfaces & method references', 'A functional interface has one abstract method; lambdas supply its implementation.', 2, 'INTERMEDIATE', 30, 'Modern Java', '## Core concept
A functional interface has one abstract method; lambdas supply its implementation. Predicate tests, Function transforms, Consumer acts, and Supplier produces values.

## Engineering scenario
A price rule can be injected into an order service instead of hard-coding discount branches. Choose a named interface when domain meaning matters.

## How it works
- Input: raw amount
- Function: apply price rule
- Result: new amount

## Common pitfalls
Captured local variables must be final or effectively final. A lambda can still mutate shared objects, so functional syntax alone does not guarantee thread safety.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Replace the rule with a percentage discount and test zero.', 'Captured local variables must be final or effectively final. A lambda can still mutate shared objects, so functional syntax alone does not guarantee thread safety.', 'public class Main {
    public static void main(String[] args) {
        java.util.function.Function<Integer,Integer> discount = n -> n - 5; System.out.println(discount.apply(25));
    }
}', '20', 'Replace the rule with a percentage discount and test zero.', 'What makes an interface functional?', 'Exactly one abstract method','{"title": "Functional interfaces & method references", "stages": [{"label": "Input", "note": "raw amount"}, {"label": "Function", "note": "apply price rule"}, {"label": "Result", "note": "new amount"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('9fd7dae8-7cbd-5758-a3ef-dbcfe88cfb5e', 'c62d16e6-ce71-5d41-8fb9-cfd2498a2101', 1, 'What makes an interface functional?', 'It can contain only static methods', 'No default methods', 'Exactly one abstract method', 'Every implementation must be a lambda', 2, 'A functional interface has one abstract method; lambdas supply its implementation. Predicate tests, Function transforms, Consumer acts, and Supplier produces values. Captured local variables must be final or effectively final. A lambda can still mutate shared objects, so functional syntax alone does not guarantee thread safety.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('d95ea733-8143-5114-8535-68ee5020ef53', 'c62d16e6-ce71-5d41-8fb9-cfd2498a2101', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'Compilation fails', '20', 'No console output', 2, 'The example prints 20. A price rule can be injected into an order service instead of hard-coding discount branches. Choose a named interface when domain meaning matters.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '1c4d4985-2cef-5d6b-95c1-86bd50ccd3f2'::uuid,id,'optional-api', 'Optional & null boundaries', 'Optional represents a possibly absent return value.', 3, 'INTERMEDIATE', 30, 'Modern Java', '## Core concept
Optional represents a possibly absent return value. map transforms a present value; flatMap avoids nesting; orElseGet lazily supplies a fallback.

## Engineering scenario
A user lookup may return empty; map the account name and choose an explicit guest value at the boundary.

## How it works
- Lookup: optional user
- Map: only when present
- Fallback: if empty
- Result: explicit name

## Common pitfalls
Do not call get without checking. orElse evaluates its argument eagerly; keep expensive fallbacks in orElseGet. Optional is usually a return type, not a persistence field.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Run the example with Optional.empty and see the fallback.', 'Do not call get without checking. orElse evaluates its argument eagerly; keep expensive fallbacks in orElseGet. Optional is usually a return type, not a persistence field.', 'public class Main {
    public static void main(String[] args) {
        System.out.println(java.util.Optional.of("Ada").map(String::toUpperCase).orElse("GUEST"));
    }
}', 'ADA', 'Run the example with Optional.empty and see the fallback.', 'When is orElseGet preferable to orElse?', 'When producing the fallback is expensive','{"title": "Optional & null boundaries", "stages": [{"label": "Lookup", "note": "optional user"}, {"label": "Map", "note": "only when present"}, {"label": "Fallback", "note": "if empty"}, {"label": "Result", "note": "explicit name"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('02d30f43-95f3-5ec1-9d62-9861b25e39e1', '1c4d4985-2cef-5d6b-95c1-86bd50ccd3f2', 1, 'When is orElseGet preferable to orElse?', 'When producing the fallback is expensive', 'When mapping nested streams', 'When the value must always be null', 'When the fallback must run eagerly', 0, 'Optional represents a possibly absent return value. map transforms a present value; flatMap avoids nesting; orElseGet lazily supplies a fallback. Do not call get without checking. orElse evaluates its argument eagerly; keep expensive fallbacks in orElseGet. Optional is usually a return type, not a persistence field.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('f51f0f44-c37d-5d11-bbd7-650f79481ca8', '1c4d4985-2cef-5d6b-95c1-86bd50ccd3f2', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'No console output', 'ADA', 3, 'The example prints ADA. A user lookup may return empty; map the account name and choose an explicit guest value at the boundary.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'a18570bb-96cb-5414-9a4a-49148c91c93a'::uuid,id,'stream-collectors', 'Collectors & grouping', 'A collector describes how a stream accumulates its output.', 4, 'INTERMEDIATE', 40, 'Modern Java', '## Core concept
A collector describes how a stream accumulates its output. groupingBy groups by a key, counting aggregates counts and joining combines strings.

## Engineering scenario
Group transaction events by status to generate a dashboard summary without nested loops.

## How it works
- Events: individual items
- Classifier: first character
- Buckets: grouped keys
- Reduction: counts per key

## Common pitfalls
A stream is single use. Do not assume groupingBy uses insertion ordering; request a map supplier when ordering is part of the contract. Avoid side effects in intermediate steps.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Group by word length and display the count of three-letter words.', 'A stream is single use. Do not assume groupingBy uses insertion ordering; request a map supplier when ordering is part of the contract. Avoid side effects in intermediate steps.', 'public class Main {
    public static void main(String[] args) {
        var counts = java.util.List.of("apple","ant","bee").stream().collect(java.util.stream.Collectors.groupingBy(s -> s.charAt(0),java.util.stream.Collectors.counting())); System.out.println(counts.get(''a''));
    }
}', '2', 'Group by word length and display the count of three-letter words.', 'What does groupingBy do?', 'Groups elements by classifier key','{"title": "Collectors & grouping", "stages": [{"label": "Events", "note": "individual items"}, {"label": "Classifier", "note": "first character"}, {"label": "Buckets", "note": "grouped keys"}, {"label": "Reduction", "note": "counts per key"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('0a8fd599-1ec6-532e-98dc-696b5622e31b', 'a18570bb-96cb-5414-9a4a-49148c91c93a', 1, 'What does groupingBy do?', 'Groups elements by classifier key', 'Runs every stream on virtual threads', 'Removes duplicate keys and values', 'Sorts elements globally', 0, 'A collector describes how a stream accumulates its output. groupingBy groups by a key, counting aggregates counts and joining combines strings. A stream is single use. Do not assume groupingBy uses insertion ordering; request a map supplier when ordering is part of the contract. Avoid side effects in intermediate steps.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('7ce06216-f06c-5696-9fa3-2c8e6fe4089c', 'a18570bb-96cb-5414-9a4a-49148c91c93a', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', '2', 'Compilation fails', 2, 'The example prints 2. Group transaction events by status to generate a dashboard summary without nested loops.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8d9b44af-8c96-5843-a2c6-78952bdc840a'::uuid,id,'records-sealed', 'Records & sealed hierarchies', 'Records define transparent data carriers with generated accessors, equals, hashCode and toString.', 5, 'INTERMEDIATE', 35, 'Modern Java', '## Core concept
Records define transparent data carriers with generated accessors, equals, hashCode and toString. Sealed types explicitly constrain permitted direct subtypes.

## Engineering scenario
Model a payment result as a finite success or failure hierarchy; each result carries its relevant data.

## How it works
- Result: sealed boundary
- Success: record data
- Failure: record reason
- Caller: handle each variant

## Common pitfalls
A record''s fields are final but referenced objects can be mutable. Use defensive copies for collection components. Sealed hierarchies support exhaustive reasoning, not automatic validation.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Add a compact record constructor to reject an invalid ID.', 'A record''s fields are final but referenced objects can be mutable. Use defensive copies for collection components. Sealed hierarchies support exhaustive reasoning, not automatic validation.', 'public class Main {
    public static void main(String[] args) {
        record Order(int id, String status) {} var order = new Order(42,"PAID"); System.out.println(order.status());
    }
}', 'PAID', 'Add a compact record constructor to reject an invalid ID.', 'Are records deeply immutable automatically?', 'No, referenced components can still be mutable','{"title": "Records & sealed hierarchies", "stages": [{"label": "Result", "note": "sealed boundary"}, {"label": "Success", "note": "record data"}, {"label": "Failure", "note": "record reason"}, {"label": "Caller", "note": "handle each variant"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('18a31294-c33a-59cf-a20e-f6ed70cf671a', '8d9b44af-8c96-5843-a2c6-78952bdc840a', 1, 'Are records deeply immutable automatically?', 'Yes, all collections become immutable', 'Yes, the JVM clones every component', 'No, every record field is non-final', 'No, referenced components can still be mutable', 3, 'Records define transparent data carriers with generated accessors, equals, hashCode and toString. Sealed types explicitly constrain permitted direct subtypes. A record''s fields are final but referenced objects can be mutable. Use defensive copies for collection components. Sealed hierarchies support exhaustive reasoning, not automatic validation.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e0fa2e6b-0cc0-5afb-bd7e-ce5fbc864728', '8d9b44af-8c96-5843-a2c6-78952bdc840a', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'Compilation fails', 'No console output', 'PAID', 3, 'The example prints PAID. Model a payment result as a finite success or failure hierarchy; each result carries its relevant data.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'cf8f636c-fd50-57b4-8061-3e181a105380'::uuid,id,'pattern-switch', 'Pattern matching for switch (Java 21)', 'Java 21 supports pattern matching for switch and record patterns.', 6, 'INTERMEDIATE', 35, 'Modern Java', '## Core concept
Java 21 supports pattern matching for switch and record patterns. A type pattern binds a matched value, reducing casts; the switch must be exhaustive.

## Engineering scenario
Process payment events according to their runtime type and use guards to distinguish valid and invalid numeric inputs.

## How it works
- Object: incoming payload
- Match: type or record shape
- Bind: extract typed value
- Branch: exhaustive result

## Common pitfalls
Place specific patterns before broader ones to avoid dominance errors. Decide how null is handled explicitly; absent case null usually results in NullPointerException.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Add an explicit branch for a negative integer and a null test.', 'Place specific patterns before broader ones to avoid dominance errors. Decide how null is handled explicitly; absent case null usually results in NullPointerException.', 'public class Main {
    public static void main(String[] args) {
        Object event = 7; String result = switch(event) { case Integer n when n > 0 -> "positive"; case Integer n -> "other"; case String s -> s; case null -> "missing"; default -> "unknown"; }; System.out.println(result);
    }
}', 'positive', 'Add an explicit branch for a negative integer and a null test.', 'Why must a switch expression be exhaustive?', 'It must produce a value for every permitted input path','{"title": "Pattern matching for switch (Java 21)", "stages": [{"label": "Object", "note": "incoming payload"}, {"label": "Match", "note": "type or record shape"}, {"label": "Bind", "note": "extract typed value"}, {"label": "Branch", "note": "exhaustive result"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('8e61f144-c094-59df-b0ef-c1c24ff0b2bc', 'cf8f636c-fd50-57b4-8061-3e181a105380', 1, 'Why must a switch expression be exhaustive?', 'It prevents all checked exceptions', 'It automatically converts null to zero', 'It must iterate over every collection', 'It must produce a value for every permitted input path', 3, 'Java 21 supports pattern matching for switch and record patterns. A type pattern binds a matched value, reducing casts; the switch must be exhaustive. Place specific patterns before broader ones to avoid dominance errors. Decide how null is handled explicitly; absent case null usually results in NullPointerException.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('f107387f-cda1-582c-a034-237ed4a28ddd', 'cf8f636c-fd50-57b4-8061-3e181a105380', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'positive', 'The program throws an exception', 'Compilation fails', 1, 'The example prints positive. Process payment events according to their runtime type and use guards to distinguish valid and invalid numeric inputs.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'efaebaea-e0e4-5ff1-9a9c-8950a99a67a7'::uuid,id,'sequenced-collections', 'Sequenced collections (Java 21)', 'Java 21 adds sequenced collection interfaces for collections with a defined encounter order.', 7, 'INTERMEDIATE', 30, 'Modern Java', '## Core concept
Java 21 adds sequenced collection interfaces for collections with a defined encounter order. first and last access and reversed views provide consistent APIs across ordered types.

## Engineering scenario
A timeline can expose newest and oldest events without copying and reversing an entire list.

## How it works
- Encounter order: chronological list
- First: oldest
- Last: newest
- Reversed view: opposite encounter order

## Common pitfalls
reversed is commonly a view rather than an independent snapshot. Operations on the view can affect the original if it supports mutations. Do not assume all collections are sequenced.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Append an item through the original list and inspect the reversed view.', 'reversed is commonly a view rather than an independent snapshot. Operations on the view can affect the original if it supports mutations. Do not assume all collections are sequenced.', 'public class Main {
    public static void main(String[] args) {
        var names = new java.util.ArrayList<>(java.util.List.of("first","second","last")); System.out.println(names.reversed().getFirst());
    }
}', 'last', 'Append an item through the original list and inspect the reversed view.', 'What does List.reversed return?', 'A reverse-ordered view of the list','{"title": "Sequenced collections (Java 21)", "stages": [{"label": "Encounter order", "note": "chronological list"}, {"label": "First", "note": "oldest"}, {"label": "Last", "note": "newest"}, {"label": "Reversed view", "note": "opposite encounter order"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('3c76ad72-b33b-55c0-acfc-dcae8e3919be', 'efaebaea-e0e4-5ff1-9a9c-8950a99a67a7', 1, 'What does List.reversed return?', 'An unordered HashSet', 'A sorted list by natural order', 'A reverse-ordered view of the list', 'A defensive immutable copy in every implementation', 2, 'Java 21 adds sequenced collection interfaces for collections with a defined encounter order. first and last access and reversed views provide consistent APIs across ordered types. reversed is commonly a view rather than an independent snapshot. Operations on the view can affect the original if it supports mutations. Do not assume all collections are sequenced.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('525555f9-397b-56cc-b7e3-88d139dda0eb', 'efaebaea-e0e4-5ff1-9a9c-8950a99a67a7', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'last', 'Compilation fails', 'The program throws an exception', 1, 'The example prints last. A timeline can expose newest and oldest events without copying and reversing an entire list.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '5c604095-6d37-512c-bfb3-54397128ca5b'::uuid,id,'date-time-api', 'Time, zones & immutable dates', 'Instant is a point on the UTC timeline; LocalDate is a date without a time zone; ZonedDateTime combines local clock fields with a region and offset..', 8, 'INTERMEDIATE', 35, 'Modern Java', '## Core concept
Instant is a point on the UTC timeline; LocalDate is a date without a time zone; ZonedDateTime combines local clock fields with a region and offset.

## Engineering scenario
Store event timestamps as instants and convert to the user''s zone when presenting a report. Use LocalDate for birthdays or billing dates.

## How it works
- Instant: UTC timestamp
- Zone rules: region
- Local display: calendar and time
- Persistence: keep chosen semantics

## Common pitfalls
A fixed offset is not a region''s time-zone rules. Daylight-saving transitions can create gaps or overlaps. Inject Clock in business logic to make tests deterministic.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Convert the same instant to Asia/Kolkata and compare dates.', 'A fixed offset is not a region''s time-zone rules. Daylight-saving transitions can create gaps or overlaps. Inject Clock in business logic to make tests deterministic.', 'public class Main {
    public static void main(String[] args) {
        var instant=java.time.Instant.parse("2025-01-01T00:00:00Z"); System.out.println(instant.atZone(java.time.ZoneId.of("America/New_York")).toLocalDate());
    }
}', '2024-12-31', 'Convert the same instant to Asia/Kolkata and compare dates.', 'Which type is best for a recorded event timestamp?', 'Instant','{"title": "Time, zones & immutable dates", "stages": [{"label": "Instant", "note": "UTC timestamp"}, {"label": "Zone rules", "note": "region"}, {"label": "Local display", "note": "calendar and time"}, {"label": "Persistence", "note": "keep chosen semantics"}]}'::jsonb FROM modules WHERE slug='modern-java';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('2c585112-d39e-50b3-8ef9-6198920e3d94', '5c604095-6d37-512c-bfb3-54397128ca5b', 1, 'Which type is best for a recorded event timestamp?', 'Period', 'Instant', 'LocalTime', 'LocalDate', 1, 'Instant is a point on the UTC timeline; LocalDate is a date without a time zone; ZonedDateTime combines local clock fields with a region and offset. A fixed offset is not a region''s time-zone rules. Daylight-saving transitions can create gaps or overlaps. Inject Clock in business logic to make tests deterministic.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('180db203-e3ed-5dfa-8fe0-d5a330b7957f', '5c604095-6d37-512c-bfb3-54397128ca5b', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'Compilation fails', '2024-12-31', 3, 'The example prints 2024-12-31. Store event timestamps as instants and convert to the user''s zone when presenting a report. Use LocalDate for birthdays or billing dates.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '3848a78b-50ca-5505-ba19-22f5ff475813'::uuid,id,'thread-lifecycle', 'Thread lifecycle & interruption', 'A thread proceeds through states such as NEW, RUNNABLE, WAITING and TERMINATED.', 2, 'INTERMEDIATE', 35, 'Concurrency', '## Core concept
A thread proceeds through states such as NEW, RUNNABLE, WAITING and TERMINATED. Interruption is cooperative cancellation; blocking methods may throw InterruptedException.

## Engineering scenario
A background worker should exit promptly when the service shuts down rather than blocking forever on a queue.

## How it works
- NEW: constructed
- RUNNABLE: started
- WAITING: blocked for work
- TERMINATED: completed

## Common pitfalls
InterruptedException clears the interrupt flag; propagate the exception or restore the flag when unable to propagate. Do not use Thread.stop.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Add a worker that checks Thread.currentThread().isInterrupted.', 'InterruptedException clears the interrupt flag; propagate the exception or restore the flag when unable to propagate. Do not use Thread.stop.', 'public class Main {
    public static void main(String[] args) {
        Thread t = new Thread(() -> {}); System.out.println(t.getState()); t.start(); try { t.join(); } catch(InterruptedException e) { Thread.currentThread().interrupt(); } System.out.println(t.getState());
    }
}', 'NEW
TERMINATED', 'Add a worker that checks Thread.currentThread().isInterrupted.', 'How should a worker handle cooperative cancellation?', 'Observe interruption and finish or propagate it','{"title": "Thread lifecycle & interruption", "stages": [{"label": "NEW", "note": "constructed"}, {"label": "RUNNABLE", "note": "started"}, {"label": "WAITING", "note": "blocked for work"}, {"label": "TERMINATED", "note": "completed"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e676bc6c-5a4a-5cf5-b903-428f9c3b7479', '3848a78b-50ca-5505-ba19-22f5ff475813', 1, 'How should a worker handle cooperative cancellation?', 'Use Thread.stop on every worker', 'Always start another worker', 'Ignore InterruptedException', 'Observe interruption and finish or propagate it', 3, 'A thread proceeds through states such as NEW, RUNNABLE, WAITING and TERMINATED. Interruption is cooperative cancellation; blocking methods may throw InterruptedException. InterruptedException clears the interrupt flag; propagate the exception or restore the flag when unable to propagate. Do not use Thread.stop.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('019c7e5c-4146-59e1-9f9e-e058963e1daf', '3848a78b-50ca-5505-ba19-22f5ff475813', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'NEW / TERMINATED', 'The program throws an exception', 'No console output', 'Compilation fails', 0, 'The example prints NEW / TERMINATED. A background worker should exit promptly when the service shuts down rather than blocking forever on a queue.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'c04e84e6-1bb5-5d39-ae86-99efd25dea78'::uuid,id,'locks-atomics', 'Locks, visibility & atomic operations', 'Shared mutable state needs coordination.', 3, 'ADVANCED', 40, 'Concurrency', '## Core concept
Shared mutable state needs coordination. synchronized protects critical sections and provides visibility; AtomicInteger performs atomic updates; volatile provides visibility but not compound atomicity.

## Engineering scenario
Two requests increment the same inventory statistic; an atomic counter prevents lost increments.

## How it works
- Thread A: increment request
- Atomic counter: indivisible update
- Thread B: increment request
- Result: both updates retained

## Common pitfalls
Use a consistent lock order. Do not protect related invariants with separate atomic counters unless the compound change is also synchronized.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Change the example to maintain two counters together under a lock.', 'Use a consistent lock order. Do not protect related invariants with separate atomic counters unless the compound change is also synchronized.', 'public class Main {
    public static void main(String[] args) {
        var counter=new java.util.concurrent.atomic.AtomicInteger(0); try(var pool=java.util.concurrent.Executors.newFixedThreadPool(2)){ for(int i=0;i<100;i++)pool.submit(counter::incrementAndGet); } System.out.println(counter.get());
    }
}', '100', 'Change the example to maintain two counters together under a lock.', 'Why does volatile int not make count++ atomic?', 'Read, modify and write are separate operations','{"title": "Locks, visibility & atomic operations", "stages": [{"label": "Thread A", "note": "increment request"}, {"label": "Atomic counter", "note": "indivisible update"}, {"label": "Thread B", "note": "increment request"}, {"label": "Result", "note": "both updates retained"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('31de8c12-6f38-538a-9396-ceb89d95471f', 'c04e84e6-1bb5-5d39-ae86-99efd25dea78', 1, 'Why does volatile int not make count++ atomic?', 'Volatile variables can never be read', 'Volatile is only legal on booleans', 'Read, modify and write are separate operations', 'Volatile removes memory visibility', 2, 'Shared mutable state needs coordination. synchronized protects critical sections and provides visibility; AtomicInteger performs atomic updates; volatile provides visibility but not compound atomicity. Use a consistent lock order. Do not protect related invariants with separate atomic counters unless the compound change is also synchronized.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('cceee0a7-243f-59d0-a514-b87dadbb27f1', 'c04e84e6-1bb5-5d39-ae86-99efd25dea78', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', '100', 'The program throws an exception', 'No console output', 1, 'The example prints 100. Two requests increment the same inventory statistic; an atomic counter prevents lost increments.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '0b74837c-d184-5e0d-9741-c591aebae8ac'::uuid,id,'executor-futures', 'Executors, futures & bounded work', 'ExecutorService separates task submission from worker management.', 4, 'ADVANCED', 40, 'Concurrency', '## Core concept
ExecutorService separates task submission from worker management. A Future represents a result that may not yet exist; get waits and reports task failures.

## Engineering scenario
Parallelize independent order validation work while limiting queue capacity and worker concurrency to downstream limits.

## How it works
- Submit: task
- Queue: pending work
- Workers: bounded resources
- Future: result or failure

## Common pitfalls
An unbounded task queue may accumulate memory under overload. Define rejection/backpressure and shut down executors deliberately. Avoid waiting on the same saturated pool.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Submit an exception-throwing task and inspect ExecutionException.', 'An unbounded task queue may accumulate memory under overload. Define rejection/backpressure and shut down executors deliberately. Avoid waiting on the same saturated pool.', 'public class Main {
    public static void main(String[] args) {
        try(var pool=java.util.concurrent.Executors.newFixedThreadPool(2)){ var result=pool.submit(() -> 6*7); try { System.out.println(result.get()); } catch(Exception e){ throw new RuntimeException(e); } }
    }
}', '42', 'Submit an exception-throwing task and inspect ExecutionException.', 'What does Future.get do before completion?', 'Waits for completion or failure','{"title": "Executors, futures & bounded work", "stages": [{"label": "Submit", "note": "task"}, {"label": "Queue", "note": "pending work"}, {"label": "Workers", "note": "bounded resources"}, {"label": "Future", "note": "result or failure"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('4a841600-758b-5efc-8092-b94c6dde89c5', '0b74837c-d184-5e0d-9741-c591aebae8ac', 1, 'What does Future.get do before completion?', 'Waits for completion or failure', 'Duplicates the submitted task', 'Returns the worker thread', 'Guarantees the task is cancelled', 0, 'ExecutorService separates task submission from worker management. A Future represents a result that may not yet exist; get waits and reports task failures. An unbounded task queue may accumulate memory under overload. Define rejection/backpressure and shut down executors deliberately. Avoid waiting on the same saturated pool.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('256406ec-d9c6-52ca-92c9-95058a853948', '0b74837c-d184-5e0d-9741-c591aebae8ac', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', '42', 'Compilation fails', 2, 'The example prints 42. Parallelize independent order validation work while limiting queue capacity and worker concurrency to downstream limits.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'fd7517e1-3fba-5a70-96e0-9f93aa1c8579'::uuid,id,'completable-future', 'CompletableFuture composition', 'CompletableFuture provides asynchronous stages.', 5, 'ADVANCED', 40, 'Concurrency', '## Core concept
CompletableFuture provides asynchronous stages. thenApply maps a completed result, thenCompose chains a dependent future, and thenCombine joins independent results.

## Engineering scenario
Fetch a profile and its preferences independently, compose the view, and establish a deadline for the whole request.

## How it works
- Stage A: fetch profile
- Stage B: fetch preferences
- Combine: merge independent values
- Result: complete or fail

## Common pitfalls
Async variants may use the common ForkJoinPool by default; blocking I/O belongs in an explicit suitable executor. Distinguish timeout, cancellation and actual task termination.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Add a stage which throws and handle it with exceptionally.', 'Async variants may use the common ForkJoinPool by default; blocking I/O belongs in an explicit suitable executor. Distinguish timeout, cancellation and actual task termination.', 'public class Main {
    public static void main(String[] args) {
        var a=java.util.concurrent.CompletableFuture.completedFuture("Java"); var b=java.util.concurrent.CompletableFuture.completedFuture(21); System.out.println(a.thenCombine(b,(name,version)->name+" "+version).join());
    }
}', 'Java 21', 'Add a stage which throws and handle it with exceptionally.', 'Which method flattens a dependent future?', 'thenCompose','{"title": "CompletableFuture composition", "stages": [{"label": "Stage A", "note": "fetch profile"}, {"label": "Stage B", "note": "fetch preferences"}, {"label": "Combine", "note": "merge independent values"}, {"label": "Result", "note": "complete or fail"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('01459c09-a815-568f-b8da-d5922d7d66ba', 'fd7517e1-3fba-5a70-96e0-9f93aa1c8579', 1, 'Which method flattens a dependent future?', 'thenCompose', 'thenAccept', 'thenApply always', 'completeOnTimeout', 0, 'CompletableFuture provides asynchronous stages. thenApply maps a completed result, thenCompose chains a dependent future, and thenCombine joins independent results. Async variants may use the common ForkJoinPool by default; blocking I/O belongs in an explicit suitable executor. Distinguish timeout, cancellation and actual task termination.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('1aca0dfb-2f6b-5742-bdaf-d6c67ffdcdb0', 'fd7517e1-3fba-5a70-96e0-9f93aa1c8579', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Java 21', 'Compilation fails', 'The program throws an exception', 1, 'The example prints Java 21. Fetch a profile and its preferences independently, compose the view, and establish a deadline for the whole request.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'a352dd74-c77c-5852-a14c-a7cbe73db9b0'::uuid,id,'virtual-threads', 'Virtual threads (Java 21)', 'Virtual threads are lightweight JVM-managed threads useful for high-concurrency blocking I/O.', 6, 'ADVANCED', 40, 'Concurrency', '## Core concept
Virtual threads are lightweight JVM-managed threads useful for high-concurrency blocking I/O. Java 21 finalizes them; they are not a way to accelerate CPU-bound computations.

## Engineering scenario
A service can handle many concurrent network waits with one virtual thread per task while bounding scarce database connections.

## How it works
- Request: one virtual thread
- Blocking I/O: park/unmount where supported
- Carrier: serve other work
- Resume: continue request

## Common pitfalls
Do not pool virtual threads just to limit concurrency; use a semaphore for scarce resources. In Java 21 some blocking operations in synchronized/native regions can pin carriers. Measure before tuning.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Run several tasks and compare isVirtual with a fixed pool.', 'Do not pool virtual threads just to limit concurrency; use a semaphore for scarce resources. In Java 21 some blocking operations in synchronized/native regions can pin carriers. Measure before tuning.', 'public class Main {
    public static void main(String[] args) {
        try(var executor=java.util.concurrent.Executors.newVirtualThreadPerTaskExecutor()){ var f=executor.submit(()->Thread.currentThread().isVirtual()); try { System.out.println(f.get()); } catch(Exception e){ throw new RuntimeException(e); } }
    }
}', 'true', 'Run several tasks and compare isVirtual with a fixed pool.', 'What is a suitable virtual-thread workload?', 'Many independent blocking I/O tasks','{"title": "Virtual threads (Java 21)", "stages": [{"label": "Request", "note": "one virtual thread"}, {"label": "Blocking I/O", "note": "park/unmount where supported"}, {"label": "Carrier", "note": "serve other work"}, {"label": "Resume", "note": "continue request"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('72a2e6cf-1e0a-5aeb-bb63-d20d2fa2452d', 'a352dd74-c77c-5852-a14c-a7cbe73db9b0', 1, 'What is a suitable virtual-thread workload?', 'Making one CPU-bound loop instantly faster', 'Replacing every synchronization primitive', 'Eliminating database connection limits', 'Many independent blocking I/O tasks', 3, 'Virtual threads are lightweight JVM-managed threads useful for high-concurrency blocking I/O. Java 21 finalizes them; they are not a way to accelerate CPU-bound computations. Do not pool virtual threads just to limit concurrency; use a semaphore for scarce resources. In Java 21 some blocking operations in synchronized/native regions can pin carriers. Measure before tuning.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('fc9cff8f-5439-5c4c-bf3d-6cd8897ae0e6', 'a352dd74-c77c-5852-a14c-a7cbe73db9b0', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'true', 'Compilation fails', 'No console output', 'The program throws an exception', 0, 'The example prints true. A service can handle many concurrent network waits with one virtual thread per task while bounding scarce database connections.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'dacc80d4-2692-5799-995f-65d53ef78c51'::uuid,id,'concurrent-collections', 'Concurrent collections & producer-consumer', 'ConcurrentHashMap supports concurrent map operations.', 7, 'ADVANCED', 40, 'Concurrency', '## Core concept
ConcurrentHashMap supports concurrent map operations. BlockingQueue coordinates producers and consumers and can provide bounded backpressure.

## Engineering scenario
A bounded queue buffers jobs while workers consume them; callers must decide whether to wait, reject or retry when full.

## How it works
- Producer: submit job
- Bounded queue: buffer
- Consumer: remove job
- Backpressure: reject or wait when full

## Common pitfalls
Individual map operations are safe, but multi-step check-then-act logic may not be. Use compute or other atomic APIs where appropriate; keep mapping functions short.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Replace offer with a timed offer and observe the full-queue behavior.', 'Individual map operations are safe, but multi-step check-then-act logic may not be. Use compute or other atomic APIs where appropriate; keep mapping functions short.', 'public class Main {
    public static void main(String[] args) {
        var q=new java.util.concurrent.ArrayBlockingQueue<String>(1); System.out.println(q.offer("job")); System.out.println(q.offer("extra")); System.out.println(q.poll());
    }
}', 'true
false
job', 'Replace offer with a timed offer and observe the full-queue behavior.', 'What is the main purpose of a bounded queue?', 'Limit queued work and expose overload','{"title": "Concurrent collections & producer-consumer", "stages": [{"label": "Producer", "note": "submit job"}, {"label": "Bounded queue", "note": "buffer"}, {"label": "Consumer", "note": "remove job"}, {"label": "Backpressure", "note": "reject or wait when full"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('69c63c8f-8331-5f47-b78a-73cc286fcd0b', 'dacc80d4-2692-5799-995f-65d53ef78c51', 1, 'What is the main purpose of a bounded queue?', 'Limit queued work and expose overload', 'Guarantee infinite capacity', 'Replace all thread synchronization', 'Make every task exactly once', 0, 'ConcurrentHashMap supports concurrent map operations. BlockingQueue coordinates producers and consumers and can provide bounded backpressure. Individual map operations are safe, but multi-step check-then-act logic may not be. Use compute or other atomic APIs where appropriate; keep mapping functions short.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('148c427c-e9d8-5447-a964-bd641bc0486d', 'dacc80d4-2692-5799-995f-65d53ef78c51', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'true / false / job', 'No console output', 'The program throws an exception', 1, 'The example prints true / false / job. A bounded queue buffers jobs while workers consume them; callers must decide whether to wait, reject or retry when full.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8d445cf0-0488-56f4-a75b-9d7fe32e9921'::uuid,id,'deadlocks-debugging', 'Deadlocks, livelocks & diagnostics', 'Deadlock occurs when tasks hold resources while waiting in a cycle.', 8, 'ADVANCED', 40, 'Concurrency', '## Core concept
Deadlock occurs when tasks hold resources while waiting in a cycle. Livelock occurs when tasks keep changing state without progress. Starvation means some tasks rarely obtain resources.

## Engineering scenario
Two transfer operations can acquire account locks in opposite order. Establish ordering based on stable account identifiers.

## How it works
- Task A: holds lock 1
- Task B: holds lock 2
- Wait A: lock 2
- Wait B: lock 1, forming cycle

## Common pitfalls
Thread dumps reveal blocked threads and lock owners. Use JFR and metrics to understand contention; avoid diagnosing all high latency as deadlock.

## Try it yourself
Run the Java 21 example, then change the inputs and predict the result before running again.

Describe a stable lock ordering for transferring money between accounts.', 'Thread dumps reveal blocked threads and lock owners. Use JFR and metrics to understand contention; avoid diagnosing all high latency as deadlock.', 'public class Main {
    public static void main(String[] args) {
        var lock=new java.util.concurrent.locks.ReentrantLock(); lock.lock(); try{System.out.println(lock.isHeldByCurrentThread());}finally{lock.unlock();} System.out.println(lock.isLocked());
    }
}', 'true
false', 'Describe a stable lock ordering for transferring money between accounts.', 'What prevents cyclic lock acquisition?', 'Consistent global lock ordering','{"title": "Deadlocks, livelocks & diagnostics", "stages": [{"label": "Task A", "note": "holds lock 1"}, {"label": "Task B", "note": "holds lock 2"}, {"label": "Wait A", "note": "lock 2"}, {"label": "Wait B", "note": "lock 1, forming cycle"}]}'::jsonb FROM modules WHERE slug='concurrency';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('6e0b4b98-11db-5ca2-a9a1-92728e3f816b', '8d445cf0-0488-56f4-a75b-9d7fe32e9921', 1, 'What prevents cyclic lock acquisition?', 'Remove all timeouts from network calls', 'Consistent global lock ordering', 'Use mutable lock names', 'Always increase thread count', 1, 'Deadlock occurs when tasks hold resources while waiting in a cycle. Livelock occurs when tasks keep changing state without progress. Starvation means some tasks rarely obtain resources. Thread dumps reveal blocked threads and lock owners. Use JFR and metrics to understand contention; avoid diagnosing all high latency as deadlock.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('04286037-0ade-55b3-b102-faec6b96b0cd', '8d445cf0-0488-56f4-a75b-9d7fe32e9921', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Compilation fails', 'The program throws an exception', 'true / false', 3, 'The example prints true / false. Two transfer operations can acquire account locks in opposite order. Establish ordering based on stable account identifiers.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '4b902173-50db-5ca4-9ec7-5e2711deef96'::uuid,id,'relational-modeling', 'Relational modeling & constraints', 'Tables represent facts, primary keys identify rows, foreign keys link related rows, and unique/check constraints enforce invariants at the database boundary..', 2, 'INTERMEDIATE', 35, 'Database Sql', '## Core concept
Tables represent facts, primary keys identify rows, foreign keys link related rows, and unique/check constraints enforce invariants at the database boundary.

## Engineering scenario
An order references an existing customer; a unique order reference prevents duplicate imports and a check rejects negative quantities.

## How it works
- Customer: primary key
- Order: foreign key
- Constraint: verify existence
- Commit: valid rows only

## Common pitfalls
Validate at the API and enforce durable invariants in the DB too. A foreign key alone does not make a nullable column mandatory; use NOT NULL when required.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design a product/order_item schema with a composite unique key.', 'Validate at the API and enforce durable invariants in the DB too. A foreign key alone does not make a nullable column mandatory; use NOT NULL when required.', 'public class Main {
    public static void main(String[] args) {
        var customers=java.util.Set.of(10,20); System.out.println(customers.contains(10)); System.out.println(customers.contains(30));
    }
}', 'true
false', 'Design a product/order_item schema with a composite unique key.', 'What does a foreign key enforce?', 'Referenced key existence for non-null values','{"title": "Relational modeling & constraints", "stages": [{"label": "Customer", "note": "primary key"}, {"label": "Order", "note": "foreign key"}, {"label": "Constraint", "note": "verify existence"}, {"label": "Commit", "note": "valid rows only"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('8032c3d7-771c-5e91-a90b-3e593e57ae74', '4b902173-50db-5ca4-9ec7-5e2711deef96', 1, 'What does a foreign key enforce?', 'Global sorting of the child table', 'Automatic encryption of data', 'Referenced key existence for non-null values', 'Always non-null columns', 2, 'Tables represent facts, primary keys identify rows, foreign keys link related rows, and unique/check constraints enforce invariants at the database boundary. Validate at the API and enforce durable invariants in the DB too. A foreign key alone does not make a nullable column mandatory; use NOT NULL when required.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('454013f6-eee0-56e9-9926-193e97764e95', '4b902173-50db-5ca4-9ec7-5e2711deef96', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'Compilation fails', 'true / false', 3, 'The example prints true / false. An order references an existing customer; a unique order reference prevents duplicate imports and a check rejects negative quantities.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '890d2f48-d13f-5220-b0fc-1e502d52be67'::uuid,id,'sql-querying', 'Filtering, sorting & aggregation', 'WHERE filters rows, GROUP BY forms groups, HAVING filters aggregate groups, and ORDER BY establishes result ordering.', 3, 'INTERMEDIATE', 40, 'Database Sql', '## Core concept
WHERE filters rows, GROUP BY forms groups, HAVING filters aggregate groups, and ORDER BY establishes result ordering. LIMIT needs deterministic ordering for stable pagination.

## Engineering scenario
Calculate totals by customer and only show accounts whose aggregate exceeds a threshold.

## How it works
- Rows: source
- WHERE: filter
- GROUP BY: aggregate
- HAVING: filter groups
- ORDER BY: sort

## Common pitfalls
COUNT(*) counts rows; COUNT(column) ignores nulls. Without ORDER BY result order is unspecified. Use parameters, not string concatenation.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Write SELECT customer_id, SUM(amount) with HAVING and an ORDER BY tie-breaker.', 'COUNT(*) counts rows; COUNT(column) ignores nulls. Without ORDER BY result order is unspecified. Use parameters, not string concatenation.', 'public class Main {
    public static void main(String[] args) {
        var total=java.util.List.of(10,30,50).stream().filter(n->n>=30).mapToInt(Integer::intValue).sum(); System.out.println(total);
    }
}', '80', 'Write SELECT customer_id, SUM(amount) with HAVING and an ORDER BY tie-breaker.', 'Which clause filters after grouping?', 'HAVING','{"title": "Filtering, sorting & aggregation", "stages": [{"label": "Rows", "note": "source"}, {"label": "WHERE", "note": "filter"}, {"label": "GROUP BY", "note": "aggregate"}, {"label": "HAVING", "note": "filter groups"}, {"label": "ORDER BY", "note": "sort"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('44f80594-152e-5023-a6b6-770eff84b793', '890d2f48-d13f-5220-b0fc-1e502d52be67', 1, 'Which clause filters after grouping?', 'FROM', 'JOIN', 'WHERE', 'HAVING', 3, 'WHERE filters rows, GROUP BY forms groups, HAVING filters aggregate groups, and ORDER BY establishes result ordering. LIMIT needs deterministic ordering for stable pagination. COUNT(*) counts rows; COUNT(column) ignores nulls. Without ORDER BY result order is unspecified. Use parameters, not string concatenation.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('6578b8bf-d537-5990-a2a9-6a1221793d27', '890d2f48-d13f-5220-b0fc-1e502d52be67', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', '80', 'No console output', 'The program throws an exception', 1, 'The example prints 80. Calculate totals by customer and only show accounts whose aggregate exceeds a threshold.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '46137e71-cb79-532f-bbfe-fff41fabfe57'::uuid,id,'sql-join-windows', 'Join types & window functions', 'INNER JOIN returns matches; LEFT JOIN retains left rows even without matches.', 4, 'INTERMEDIATE', 45, 'Database Sql', '## Core concept
INNER JOIN returns matches; LEFT JOIN retains left rows even without matches. Window functions compute over partitions without collapsing rows.

## Engineering scenario
Show all customers including those without orders, then rank each customer''s orders by their purchase date.

## How it works
- Customers: all left rows
- Orders: matching right rows
- LEFT JOIN: keep unmatched
- Window: calculate rank per customer

## Common pitfalls
A predicate on the right table in WHERE may turn a LEFT JOIN into effective inner-join behavior. Use correct ON predicates and explicit window ordering.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Write a LEFT JOIN and ROW_NUMBER over customer_id with timestamp and ID order.', 'A predicate on the right table in WHERE may turn a LEFT JOIN into effective inner-join behavior. Use correct ON predicates and explicit window ordering.', 'public class Main {
    public static void main(String[] args) {
        var orders=java.util.Map.of("Ada",2); for(String name:java.util.List.of("Ada","Bob"))System.out.println(name+":"+orders.getOrDefault(name,0));
    }
}', 'Ada:2
Bob:0', 'Write a LEFT JOIN and ROW_NUMBER over customer_id with timestamp and ID order.', 'Which join retains unmatched left rows?', 'LEFT JOIN','{"title": "Join types & window functions", "stages": [{"label": "Customers", "note": "all left rows"}, {"label": "Orders", "note": "matching right rows"}, {"label": "LEFT JOIN", "note": "keep unmatched"}, {"label": "Window", "note": "calculate rank per customer"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('8630e4e4-6b35-5bb6-be85-e4cdbc42d066', '46137e71-cb79-532f-bbfe-fff41fabfe57', 1, 'Which join retains unmatched left rows?', 'INNER JOIN', 'NATURAL INNER JOIN', 'LEFT JOIN', 'CROSS JOIN', 2, 'INNER JOIN returns matches; LEFT JOIN retains left rows even without matches. Window functions compute over partitions without collapsing rows. A predicate on the right table in WHERE may turn a LEFT JOIN into effective inner-join behavior. Use correct ON predicates and explicit window ordering.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('7c941117-e217-5bbb-a390-01458b553606', '46137e71-cb79-532f-bbfe-fff41fabfe57', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'No console output', 'The program throws an exception', 'Ada:2 / Bob:0', 3, 'The example prints Ada:2 / Bob:0. Show all customers including those without orders, then rank each customer''s orders by their purchase date.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'f5d60297-7b65-582a-a559-9a01693c626f'::uuid,id,'indexes-explain', 'Indexes & query plans', 'Indexes are auxiliary structures used to find rows efficiently.', 5, 'ADVANCED', 45, 'Database Sql', '## Core concept
Indexes are auxiliary structures used to find rows efficiently. B-tree indexes commonly help equality and range predicates; the planner chooses a plan based on statistics and estimated cost.

## Engineering scenario
A list of orders queried by customer and created_at may benefit from a matching composite index. Compare execution plans before and after.

## How it works
- Predicate: query key
- Index: ordered search
- Heap: fetch matching rows
- Plan: compare cost

## Common pitfalls
Indexes consume storage and add write cost. EXPLAIN estimates; EXPLAIN ANALYZE actually executes, including writes. Check selectivity and plan changes with realistic data.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch an index for WHERE customer_id=? ORDER BY created_at DESC.', 'Indexes consume storage and add write cost. EXPLAIN estimates; EXPLAIN ANALYZE actually executes, including writes. Check selectivity and plan changes with realistic data.', 'public class Main {
    public static void main(String[] args) {
        var keys=new java.util.TreeSet<>(java.util.List.of(5,10,20,30)); System.out.println(keys.ceiling(12));
    }
}', '20', 'Sketch an index for WHERE customer_id=? ORDER BY created_at DESC.', 'Why not index every column?', 'Indexes increase storage and write overhead','{"title": "Indexes & query plans", "stages": [{"label": "Predicate", "note": "query key"}, {"label": "Index", "note": "ordered search"}, {"label": "Heap", "note": "fetch matching rows"}, {"label": "Plan", "note": "compare cost"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('21a3daa3-4a85-56be-9dfb-f3d68434dc43', 'f5d60297-7b65-582a-a559-9a01693c626f', 1, 'Why not index every column?', 'Indexes delete duplicate data automatically', 'Indexes always disable SELECT', 'Indexes prevent joins', 'Indexes increase storage and write overhead', 3, 'Indexes are auxiliary structures used to find rows efficiently. B-tree indexes commonly help equality and range predicates; the planner chooses a plan based on statistics and estimated cost. Indexes consume storage and add write cost. EXPLAIN estimates; EXPLAIN ANALYZE actually executes, including writes. Check selectivity and plan changes with realistic data.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('b771ce60-33d7-5f88-9171-e4d8d1b7f330', 'f5d60297-7b65-582a-a559-9a01693c626f', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'Compilation fails', '20', 'No console output', 2, 'The example prints 20. A list of orders queried by customer and created_at may benefit from a matching composite index. Compare execution plans before and after.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'e600fb65-4b7b-5dd8-aec1-d8b94ff2441b'::uuid,id,'isolation-locks', 'ACID, isolation & locking', 'Atomicity is all-or-nothing; consistency maintains invariants; isolation controls concurrent effects; durability persists committed data.', 6, 'ADVANCED', 45, 'Database Sql', '## Core concept
Atomicity is all-or-nothing; consistency maintains invariants; isolation controls concurrent effects; durability persists committed data. Isolation levels trade anomalies and concurrency.

## Engineering scenario
Concurrent reservations must not oversell a stock item. Use a conditional atomic UPDATE or appropriate locking inside a transaction.

## How it works
- Transaction A: read/update
- Transaction B: competing update
- Isolation: coordinate visibility
- Commit or retry: safe outcome

## Common pitfalls
Isolation behavior varies by database. PostgreSQL serialization failures require retrying the whole transaction; do not retry only the final statement.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Write a conditional SQL stock decrement with quantity > 0.', 'Isolation behavior varies by database. PostgreSQL serialization failures require retrying the whole transaction; do not retry only the final statement.', 'public class Main {
    public static void main(String[] args) {
        var stock=new java.util.concurrent.atomic.AtomicInteger(1); System.out.println(stock.compareAndSet(1,0)); System.out.println(stock.compareAndSet(1,0));
    }
}', 'true
false', 'Write a conditional SQL stock decrement with quantity > 0.', 'What should a serialization-failure retry repeat?', 'The entire transaction','{"title": "ACID, isolation & locking", "stages": [{"label": "Transaction A", "note": "read/update"}, {"label": "Transaction B", "note": "competing update"}, {"label": "Isolation", "note": "coordinate visibility"}, {"label": "Commit or retry", "note": "safe outcome"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e85f07d5-9b05-5bdb-8b39-c9b4738a39f3', 'e600fb65-4b7b-5dd8-aec1-d8b94ff2441b', 1, 'What should a serialization-failure retry repeat?', 'No operation ever needs a retry', 'The entire transaction', 'Only the COMMIT command', 'Only the last SELECT', 1, 'Atomicity is all-or-nothing; consistency maintains invariants; isolation controls concurrent effects; durability persists committed data. Isolation levels trade anomalies and concurrency. Isolation behavior varies by database. PostgreSQL serialization failures require retrying the whole transaction; do not retry only the final statement.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('133f8fa0-1198-5926-a2f8-12b758bd2407', 'e600fb65-4b7b-5dd8-aec1-d8b94ff2441b', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Compilation fails', 'The program throws an exception', 'true / false', 3, 'The example prints true / false. Concurrent reservations must not oversell a stock item. Use a conditional atomic UPDATE or appropriate locking inside a transaction.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '722469a3-fe0b-5651-8c38-d53486c60350'::uuid,id,'sql-migrations', 'Schema evolution & Flyway', 'Versioned migrations are ordered immutable changes to schema and data.', 7, 'INTERMEDIATE', 40, 'Database Sql', '## Core concept
Versioned migrations are ordered immutable changes to schema and data. Flyway records applied versions and validates checksums.

## Engineering scenario
Add a nullable column, deploy compatible code, backfill in batches and enforce the invariant after verifying existing rows.

## How it works
- V1: original schema
- V2: additive change
- V3: backfill
- V4: enforce constraints

## Common pitfalls
Do not edit an applied migration or blindly repair mismatches. Coordinate backwards-compatible changes and plan roll-forward or restore paths.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draft an expand-contract change from a name field to two fields.', 'Do not edit an applied migration or blindly repair mismatches. Coordinate backwards-compatible changes and plan roll-forward or restore paths.', 'public class Main {
    public static void main(String[] args) {
        var versions=new java.util.TreeSet<>(java.util.List.of(3,1,2)); System.out.println(versions);
    }
}', '[1, 2, 3]', 'Draft an expand-contract change from a name field to two fields.', 'Why preserve an applied migration?', 'To keep schema history and checksums consistent','{"title": "Schema evolution & Flyway", "stages": [{"label": "V1", "note": "original schema"}, {"label": "V2", "note": "additive change"}, {"label": "V3", "note": "backfill"}, {"label": "V4", "note": "enforce constraints"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('4716bc1b-53e3-5735-95d3-de3090a8eed8', '722469a3-fe0b-5651-8c38-d53486c60350', 1, 'Why preserve an applied migration?', 'Because new migrations must never be added', 'Because SQL cannot be version controlled', 'Because Flyway always drops the database', 'To keep schema history and checksums consistent', 3, 'Versioned migrations are ordered immutable changes to schema and data. Flyway records applied versions and validates checksums. Do not edit an applied migration or blindly repair mismatches. Coordinate backwards-compatible changes and plan roll-forward or restore paths.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('c56304e6-ef12-5374-8e51-27215be65093', '722469a3-fe0b-5651-8c38-d53486c60350', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'Compilation fails', '[1, 2, 3]', 3, 'The example prints [1, 2, 3]. Add a nullable column, deploy compatible code, backfill in batches and enforce the invariant after verifying existing rows.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'faeb46cd-3ec3-57b6-ab2c-383666222a5b'::uuid,id,'jdbc-pooling', 'JDBC, transactions & connection pools', 'JDBC executes SQL through connections and prepared statements.', 8, 'INTERMEDIATE', 35, 'Database Sql', '## Core concept
JDBC executes SQL through connections and prepared statements. Pools reuse connections; transactions are bound to a connection until completion.

## Engineering scenario
A high-traffic service retrieves a pooled connection for a short query and returns it promptly.

## How it works
- Request: borrow connection
- Prepared statement: bind parameters
- Database: execute query
- Finally: return connection

## Common pitfalls
Parameterize all untrusted values. Close statements and result sets via try-with-resources; tune pool size from DB capacity instead of unlimited threads.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch a try-with-resources JDBC prepared statement with one bound parameter.', 'Parameterize all untrusted values. Close statements and result sets via try-with-resources; tune pool size from DB capacity instead of unlimited threads.', 'public class Main {
    public static void main(String[] args) {
        try(var resource=new java.io.StringReader("42")){System.out.println((char)resource.read());}catch(java.io.IOException e){throw new RuntimeException(e);}
    }
}', '4', 'Sketch a try-with-resources JDBC prepared statement with one bound parameter.', 'Why use a PreparedStatement with bound parameters?', 'Separates SQL structure from untrusted values','{"title": "JDBC, transactions & connection pools", "stages": [{"label": "Request", "note": "borrow connection"}, {"label": "Prepared statement", "note": "bind parameters"}, {"label": "Database", "note": "execute query"}, {"label": "Finally", "note": "return connection"}]}'::jsonb FROM modules WHERE slug='database-sql';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('287d5a26-0e6f-5f37-aa5f-fea84881bc93', 'faeb46cd-3ec3-57b6-ab2c-383666222a5b', 1, 'Why use a PreparedStatement with bound parameters?', 'Allows arbitrary SQL identifiers as parameters', 'Always guarantees the fastest execution plan', 'Separates SQL structure from untrusted values', 'Disables database constraints', 2, 'JDBC executes SQL through connections and prepared statements. Pools reuse connections; transactions are bound to a connection until completion. Parameterize all untrusted values. Close statements and result sets via try-with-resources; tune pool size from DB capacity instead of unlimited threads.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e83feff9-72ed-562a-8ac9-2f95f9229f32', 'faeb46cd-3ec3-57b6-ab2c-383666222a5b', 2, 'Predict the console output of the Java example (line breaks shown as /).', '4', 'No console output', 'Compilation fails', 'The program throws an exception', 0, 'The example prints 4. A high-traffic service retrieves a pooled connection for a short query and returns it promptly.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '01a10196-d5b4-5f5b-b6cd-1083e9f3e544'::uuid,id,'kafka-partitions', 'Kafka topics, partitions & offsets', 'Kafka stores records in partition logs; offsets identify positions within a partition.', 2, 'ADVANCED', 40, 'Messaging', '## Core concept
Kafka stores records in partition logs; offsets identify positions within a partition. Consumer groups distribute partitions among members.

## Engineering scenario
Key orders by order ID so events for one order use the same partition and preserve partition ordering.

## How it works
- Producer: key and record
- Partition: append log
- Consumer group: one member per partition
- Offset: recorded read position

## Common pitfalls
Ordering is per partition, not global. Partition reassignment and increased partition counts affect routing. Consumer offsets track progress, not proof of business side effects.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch a three-partition order-topic assignment to two consumers.', 'Ordering is per partition, not global. Partition reassignment and increased partition counts affect routing. Consumer offsets track progress, not proof of business side effects.', 'public class Main {
    public static void main(String[] args) {
        var log=java.util.List.of("created","paid","shipped"); int offset=1; System.out.println(log.get(offset));
    }
}', 'paid', 'Sketch a three-partition order-topic assignment to two consumers.', 'Where does Kafka guarantee log ordering?', 'Within one partition','{"title": "Kafka topics, partitions & offsets", "stages": [{"label": "Producer", "note": "key and record"}, {"label": "Partition", "note": "append log"}, {"label": "Consumer group", "note": "one member per partition"}, {"label": "Offset", "note": "recorded read position"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('468b72e1-e793-5563-8a74-f87385c20f01', '01a10196-d5b4-5f5b-b6cd-1083e9f3e544', 1, 'Where does Kafka guarantee log ordering?', 'Across every topic globally', 'Only after deleting offsets', 'Within one partition', 'Across all producers regardless of partition', 2, 'Kafka stores records in partition logs; offsets identify positions within a partition. Consumer groups distribute partitions among members. Ordering is per partition, not global. Partition reassignment and increased partition counts affect routing. Consumer offsets track progress, not proof of business side effects.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('d826126d-08b4-5c30-b8c4-267a24d8b640', '01a10196-d5b4-5f5b-b6cd-1083e9f3e544', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'No console output', 'paid', 3, 'The example prints paid. Key orders by order ID so events for one order use the same partition and preserve partition ordering.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '088d96e7-c57c-5a5a-835f-07524a132250'::uuid,id,'consumer-groups', 'Consumer groups & rebalances', 'Members of a consumer group divide assigned partitions.', 3, 'ADVANCED', 40, 'Messaging', '## Core concept
Members of a consumer group divide assigned partitions. Rebalance changes assignments when members or subscriptions change; offset commits communicate progress.

## Engineering scenario
Increase a group''s consumers to parallelize work up to the number of partitions and observe the idle member beyond that limit.

## How it works
- Partitions: 3 units
- Coordinator: assign ownership
- Workers: process assignments
- Rebalance: reassign on change

## Common pitfalls
Long processing may exceed max.poll.interval.ms. Ensure work, commit and rebalance coordination; consumers are not generally safe for arbitrary multi-threaded access.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Explain what happens when one consumer leaves a three-member group.', 'Long processing may exceed max.poll.interval.ms. Ensure work, commit and rebalance coordination; consumers are not generally safe for arbitrary multi-threaded access.', 'public class Main {
    public static void main(String[] args) {
        int partitions=3, consumers=5; System.out.println(Math.min(partitions,consumers));
    }
}', '3', 'Explain what happens when one consumer leaves a three-member group.', 'How many consumers can actively own three partitions in one group?', 'At most three','{"title": "Consumer groups & rebalances", "stages": [{"label": "Partitions", "note": "3 units"}, {"label": "Coordinator", "note": "assign ownership"}, {"label": "Workers", "note": "process assignments"}, {"label": "Rebalance", "note": "reassign on change"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('c44c93fd-6980-5a2a-8935-9d9f796beb00', '088d96e7-c57c-5a5a-835f-07524a132250', 1, 'How many consumers can actively own three partitions in one group?', 'Unlimited simultaneously per partition', 'At most three', 'Always five', 'Exactly one regardless of configuration', 1, 'Members of a consumer group divide assigned partitions. Rebalance changes assignments when members or subscriptions change; offset commits communicate progress. Long processing may exceed max.poll.interval.ms. Ensure work, commit and rebalance coordination; consumers are not generally safe for arbitrary multi-threaded access.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('380ce7bd-eefb-5d10-b277-fa5bfef62ee0', '088d96e7-c57c-5a5a-835f-07524a132250', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'Compilation fails', '3', 'No console output', 2, 'The example prints 3. Increase a group''s consumers to parallelize work up to the number of partitions and observe the idle member beyond that limit.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8164cf9a-9425-56b5-8f4b-e8af3c52bc7e'::uuid,id,'message-idempotency', 'Delivery semantics & idempotency', 'At-least-once delivery may repeat a record, requiring idempotent side effects.', 4, 'ADVANCED', 40, 'Messaging', '## Core concept
At-least-once delivery may repeat a record, requiring idempotent side effects. Exactly-once guarantees depend on a boundary and transactional mechanism.

## Engineering scenario
A payment consumer records a unique event ID and updates its business row in one database transaction; a duplicate is ignored.

## How it works
- Receive: event ID
- Deduplicate: durable uniqueness
- Apply: business transaction
- Acknowledge: after commit

## Common pitfalls
Never rely only on an in-memory dedup set for durable business actions. Record completion in the same durable transaction as the action; design external operations with idempotency keys.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design a processed_event table with a unique consumer/event key.', 'Never rely only on an in-memory dedup set for durable business actions. Record completion in the same durable transaction as the action; design external operations with idempotency keys.', 'public class Main {
    public static void main(String[] args) {
        var processed=new java.util.HashSet<String>(); for(String event:java.util.List.of("e1","e1","e2"))if(processed.add(event))System.out.println(event);
    }
}', 'e1
e2', 'Design a processed_event table with a unique consumer/event key.', 'What does at-least-once delivery imply?', 'Duplicate delivery is possible','{"title": "Delivery semantics & idempotency", "stages": [{"label": "Receive", "note": "event ID"}, {"label": "Deduplicate", "note": "durable uniqueness"}, {"label": "Apply", "note": "business transaction"}, {"label": "Acknowledge", "note": "after commit"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('69786442-ba6b-59b3-9851-0d606b56c2e8', '8164cf9a-9425-56b5-8f4b-e8af3c52bc7e', 1, 'What does at-least-once delivery imply?', 'Every event arrives exactly once', 'No event can ever be delayed', 'All processing is globally ordered', 'Duplicate delivery is possible', 3, 'At-least-once delivery may repeat a record, requiring idempotent side effects. Exactly-once guarantees depend on a boundary and transactional mechanism. Never rely only on an in-memory dedup set for durable business actions. Record completion in the same durable transaction as the action; design external operations with idempotency keys.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('693348df-3d1c-51eb-8b4c-8e5841580441', '8164cf9a-9425-56b5-8f4b-e8af3c52bc7e', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'e1 / e2', 'Compilation fails', 'No console output', 'The program throws an exception', 0, 'The example prints e1 / e2. A payment consumer records a unique event ID and updates its business row in one database transaction; a duplicate is ignored.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '175b92e5-6f96-5619-8fa4-b34d0bc8c694'::uuid,id,'outbox-saga', 'Transactional outbox & sagas', 'An outbox stores events in the same database transaction as domain changes; a relay publishes them later.', 5, 'ADVANCED', 45, 'Messaging', '## Core concept
An outbox stores events in the same database transaction as domain changes; a relay publishes them later. A saga coordinates multiple local steps with explicit compensating actions.

## Engineering scenario
Place an order and record OrderCreated together; payment and fulfillment complete asynchronously with cancellation or compensation on failure.

## How it works
- DB transaction: order + outbox
- Relay: publish pending event
- Broker: deliver
- Saga: confirm or compensate

## Common pitfalls
The relay may publish twice, so consumers still need idempotency. Compensation is business logic, not a universal distributed rollback.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design order, outbox and relay states with a retry strategy.', 'The relay may publish twice, so consumers still need idempotency. Compensation is business logic, not a universal distributed rollback.', 'public class Main {
    public static void main(String[] args) {
        record Change(String order,String event){} var tx=new Change("ORDER-1","OrderCreated"); System.out.println(tx.event());
    }
}', 'OrderCreated', 'Design order, outbox and relay states with a retry strategy.', 'What is the key property of the transactional outbox?', 'Business change and event record commit together','{"title": "Transactional outbox & sagas", "stages": [{"label": "DB transaction", "note": "order + outbox"}, {"label": "Relay", "note": "publish pending event"}, {"label": "Broker", "note": "deliver"}, {"label": "Saga", "note": "confirm or compensate"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('75deab9a-7cf9-522c-84cb-2b80b4ba27df', '175b92e5-6f96-5619-8fa4-b34d0bc8c694', 1, 'What is the key property of the transactional outbox?', 'All consumers receive exactly one delivery', 'No retry is ever needed', 'Business change and event record commit together', 'Message broker and database must share one memory heap', 2, 'An outbox stores events in the same database transaction as domain changes; a relay publishes them later. A saga coordinates multiple local steps with explicit compensating actions. The relay may publish twice, so consumers still need idempotency. Compensation is business logic, not a universal distributed rollback.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('effd2c87-1d10-5724-b562-44e48c399845', '175b92e5-6f96-5619-8fa4-b34d0bc8c694', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'Compilation fails', 'OrderCreated', 3, 'The example prints OrderCreated. Place an order and record OrderCreated together; payment and fulfillment complete asynchronously with cancellation or compensation on failure.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '3e7880fe-a0de-5dc3-9636-43373a46226f'::uuid,id,'retry-dlq', 'Retries, backoff & dead-letter queues', 'Transient failures can be retried with bounded exponential backoff and jitter; permanent failures can be quarantined for investigation..', 6, 'ADVANCED', 40, 'Messaging', '## Core concept
Transient failures can be retried with bounded exponential backoff and jitter; permanent failures can be quarantined for investigation.

## Engineering scenario
An HTTP dependency briefly returns 503; retry later. An invalid schema record goes to a dead-letter topic with diagnostic metadata.

## How it works
- Consume: attempt
- Classify: transient or permanent
- Retry: bounded delay
- DLQ: quarantine after limit

## Common pitfalls
Infinite retries can block partitions or overwhelm dependencies. Do not automatically replay dead-letter records without fixing the root cause and checking idempotency.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Add a cap to backoff and define a permanent-error condition.', 'Infinite retries can block partitions or overwhelm dependencies. Do not automatically replay dead-letter records without fixing the root cause and checking idempotency.', 'public class Main {
    public static void main(String[] args) {
        for(int attempt=0;attempt<3;attempt++)System.out.println(100*(1<<attempt));
    }
}', '100
200
400', 'Add a cap to backoff and define a permanent-error condition.', 'Why add jitter to retries?', 'Reduce synchronized retry spikes','{"title": "Retries, backoff & dead-letter queues", "stages": [{"label": "Consume", "note": "attempt"}, {"label": "Classify", "note": "transient or permanent"}, {"label": "Retry", "note": "bounded delay"}, {"label": "DLQ", "note": "quarantine after limit"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('57f5543c-66a1-59f2-ad43-45354ece50a0', '3e7880fe-a0de-5dc3-9636-43373a46226f', 1, 'Why add jitter to retries?', 'Remove the need for timeouts', 'Reduce synchronized retry spikes', 'Guarantee messages order globally', 'Ensure duplicate side effects', 1, 'Transient failures can be retried with bounded exponential backoff and jitter; permanent failures can be quarantined for investigation. Infinite retries can block partitions or overwhelm dependencies. Do not automatically replay dead-letter records without fixing the root cause and checking idempotency.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('b9b7d548-8b8f-5668-b2ce-9c49a02219cc', '3e7880fe-a0de-5dc3-9636-43373a46226f', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'Compilation fails', '100 / 200 / 400', 3, 'The example prints 100 / 200 / 400. An HTTP dependency briefly returns 503; retry later. An invalid schema record goes to a dead-letter topic with diagnostic metadata.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '7f8af29c-e3e5-5bec-bac9-1d9c7147065e'::uuid,id,'event-schema', 'Event contracts & schema evolution', 'Events are contracts shared by independently deployed systems.', 7, 'ADVANCED', 35, 'Messaging', '## Core concept
Events are contracts shared by independently deployed systems. Compatibility rules govern whether new readers and writers can handle historical records.

## Engineering scenario
Add an optional currency field with a default to an order event and test old consumers before deploying a producer.

## How it works
- Old producer: version 1
- Schema check: compatibility
- New producer: additive field
- Old/new consumers: read supported records

## Common pitfalls
Do not recycle field meanings or rename required fields without compatibility planning. Keep schemas versioned and avoid leaking sensitive data into events.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Define an event schema and plan an optional-field addition.', 'Do not recycle field meanings or rename required fields without compatibility planning. Keep schemas versioned and avoid leaking sensitive data into events.', 'public class Main {
    public static void main(String[] args) {
        record Event(String id,String currency){} var e=new Event("o1","USD"); System.out.println(e.currency());
    }
}', 'USD', 'Define an event schema and plan an optional-field addition.', 'What is a safer first schema evolution?', 'Add a compatible optional field with a default where appropriate','{"title": "Event contracts & schema evolution", "stages": [{"label": "Old producer", "note": "version 1"}, {"label": "Schema check", "note": "compatibility"}, {"label": "New producer", "note": "additive field"}, {"label": "Old/new consumers", "note": "read supported records"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('65298f73-f817-5824-b856-ce6e485f04ae', '7f8af29c-e3e5-5bec-bac9-1d9c7147065e', 1, 'What is a safer first schema evolution?', 'Add a compatible optional field with a default where appropriate', 'Delete a required key unannounced', 'Embed database passwords in the payload', 'Change an existing amount from cents to dollars silently', 0, 'Events are contracts shared by independently deployed systems. Compatibility rules govern whether new readers and writers can handle historical records. Do not recycle field meanings or rename required fields without compatibility planning. Keep schemas versioned and avoid leaking sensitive data into events.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('d97cfa4d-4483-5e7d-9677-c6711d6a6540', '7f8af29c-e3e5-5bec-bac9-1d9c7147065e', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'No console output', 'USD', 3, 'The example prints USD. Add an optional currency field with a default to an order event and test old consumers before deploying a producer.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '1fe8875e-d33a-5e64-96b9-ef4206429d46'::uuid,id,'stream-processing', 'Stream processing & event time', 'Stream processors continuously transform unbounded event streams; windowing groups events in time.', 8, 'ADVANCED', 45, 'Messaging', '## Core concept
Stream processors continuously transform unbounded event streams; windowing groups events in time. Event time describes when events occurred, while processing time is when they are handled.

## Engineering scenario
Compute five-minute order totals even when a mobile client delivers events late; use watermarks and an explicit late-event policy.

## How it works
- Events: timestamped inputs
- Window: time bucket
- State: partial aggregate
- Watermark: late-data policy

## Common pitfalls
Late data, state retention and replay can change aggregates. Choose window boundaries and delivery guarantees deliberately; do not assume arrival order equals event time.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Group example event timestamps into fixed five-minute windows.', 'Late data, state retention and replay can change aggregates. Choose window boundaries and delivery guarantees deliberately; do not assume arrival order equals event time.', 'public class Main {
    public static void main(String[] args) {
        long minute=7; long windowStart=(minute/5)*5; System.out.println(windowStart);
    }
}', '5', 'Group example event timestamps into fixed five-minute windows.', 'Which timestamp represents when the business event occurred?', 'Event time','{"title": "Stream processing & event time", "stages": [{"label": "Events", "note": "timestamped inputs"}, {"label": "Window", "note": "time bucket"}, {"label": "State", "note": "partial aggregate"}, {"label": "Watermark", "note": "late-data policy"}]}'::jsonb FROM modules WHERE slug='messaging';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('bfe9ae4e-0f47-53cd-807c-f41de2a70403', '1fe8875e-d33a-5e64-96b9-ef4206429d46', 1, 'Which timestamp represents when the business event occurred?', 'Consumer startup time', 'Processing time', 'Commit offset', 'Event time', 3, 'Stream processors continuously transform unbounded event streams; windowing groups events in time. Event time describes when events occurred, while processing time is when they are handled. Late data, state retention and replay can change aggregates. Choose window boundaries and delivery guarantees deliberately; do not assume arrival order equals event time.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('76e05024-2cc8-5c38-a82c-c0629d44332f', '1fe8875e-d33a-5e64-96b9-ef4206429d46', 2, 'Predict the console output of the Java example (line breaks shown as /).', '5', 'Compilation fails', 'No console output', 'The program throws an exception', 0, 'The example prints 5. Compute five-minute order totals even when a mobile client delivers events late; use watermarks and an explicit late-event policy.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8249cdea-81e5-5943-ae3d-1595b3deeeed'::uuid,id,'maven-lifecycle', 'Maven lifecycle & dependency scopes', 'Maven defines ordered lifecycle phases including compile, test, package and verify.', 2, 'INTERMEDIATE', 35, 'Build Ci Cd', '## Core concept
Maven defines ordered lifecycle phases including compile, test, package and verify. Dependencies have scopes defining availability in classpaths.

## Engineering scenario
A Maven service runs unit tests before packaging and integration checks in verify; use test scope for test-only libraries.

## How it works
- Compile: build classes
- Test: unit tests
- Package: artifact
- Verify: integration checks

## Common pitfalls
Do not skip failing tests to publish artifacts. Pin plugin and dependency versions or use a reviewed BOM; inspect dependency:tree for conflicts.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Inspect a pom and identify its dependency scopes and plugins.', 'Do not skip failing tests to publish artifacts. Pin plugin and dependency versions or use a reviewed BOM; inspect dependency:tree for conflicts.', 'public class Main {
    public static void main(String[] args) {
        var phases=java.util.List.of("compile","test","package","verify"); System.out.println(phases.indexOf("verify")>phases.indexOf("test"));
    }
}', 'true', 'Inspect a pom and identify its dependency scopes and plugins.', 'Which Maven phase includes checks after package?', 'verify','{"title": "Maven lifecycle & dependency scopes", "stages": [{"label": "Compile", "note": "build classes"}, {"label": "Test", "note": "unit tests"}, {"label": "Package", "note": "artifact"}, {"label": "Verify", "note": "integration checks"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('db471b8a-ac5f-5746-b013-ae6621b5bfb8', '8249cdea-81e5-5943-ae3d-1595b3deeeed', 1, 'Which Maven phase includes checks after package?', 'verify', 'validate only', 'initialize', 'clean', 0, 'Maven defines ordered lifecycle phases including compile, test, package and verify. Dependencies have scopes defining availability in classpaths. Do not skip failing tests to publish artifacts. Pin plugin and dependency versions or use a reviewed BOM; inspect dependency:tree for conflicts.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('3e90aed1-cabc-5b63-9ee1-093f0d2574f5', '8249cdea-81e5-5943-ae3d-1595b3deeeed', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'true', 'The program throws an exception', 'Compilation fails', 1, 'The example prints true. A Maven service runs unit tests before packaging and integration checks in verify; use test scope for test-only libraries.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '16e3caa5-c36e-5d61-834f-de7090cd304b'::uuid,id,'gradle-build', 'Gradle tasks & reproducibility', 'Gradle models builds as tasks with inputs and outputs linked by dependencies.', 3, 'INTERMEDIATE', 35, 'Build Ci Cd', '## Core concept
Gradle models builds as tasks with inputs and outputs linked by dependencies. The wrapper pins the distribution; dependency locking and verification improve reproducibility.

## Engineering scenario
A multi-module service runs test and build using gradlew on each CI worker with consistent toolchain settings.

## How it works
- Wrapper: pinned Gradle
- Task graph: dependencies
- Execution: build/test
- Cache: reuse valid outputs

## Common pitfalls
Avoid dynamic dependency versions in releases and hidden environment inputs. A cache hit is only safe if inputs and outputs are declared correctly.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch tasks for a project using Gradle Java toolchains.', 'Avoid dynamic dependency versions in releases and hidden environment inputs. A cache hit is only safe if inputs and outputs are declared correctly.', 'public class Main {
    public static void main(String[] args) {
        var tasks=java.util.List.of("compileJava","test","assemble"); System.out.println(tasks.get(1));
    }
}', 'test', 'Sketch tasks for a project using Gradle Java toolchains.', 'What is the wrapper for?', 'Run the configured Gradle distribution consistently','{"title": "Gradle tasks & reproducibility", "stages": [{"label": "Wrapper", "note": "pinned Gradle"}, {"label": "Task graph", "note": "dependencies"}, {"label": "Execution", "note": "build/test"}, {"label": "Cache", "note": "reuse valid outputs"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('be8a5ced-cbe5-54df-9df8-7cbe882505c4', '16e3caa5-c36e-5d61-834f-de7090cd304b', 1, 'What is the wrapper for?', 'Run the configured Gradle distribution consistently', 'Automatically deploy every commit', 'Replace all dependencies with local files', 'Skip JVM requirements', 0, 'Gradle models builds as tasks with inputs and outputs linked by dependencies. The wrapper pins the distribution; dependency locking and verification improve reproducibility. Avoid dynamic dependency versions in releases and hidden environment inputs. A cache hit is only safe if inputs and outputs are declared correctly.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('241093f9-8030-51cc-b164-bc2fb34b1fca', '16e3caa5-c36e-5d61-834f-de7090cd304b', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'test', 'Compilation fails', 'The program throws an exception', 'No console output', 0, 'The example prints test. A multi-module service runs test and build using gradlew on each CI worker with consistent toolchain settings.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'b075ce56-0679-57e3-aebc-10049e9e504a'::uuid,id,'ci-quality-gates', 'CI workflows & quality gates', 'Continuous integration runs repeatable checks for every proposed change.', 4, 'INTERMEDIATE', 40, 'Build Ci Cd', '## Core concept
Continuous integration runs repeatable checks for every proposed change. Gates may include compilation, tests, dependency scanning and artifact verification.

## Engineering scenario
A pull request builds Java 21, executes tests and blocks merging when required checks fail.

## How it works
- Commit: source change
- Build: compile
- Quality gate: tests and scans
- Result: merge decision

## Common pitfalls
Use least-privilege CI tokens, pin external actions and do not expose deployment secrets to untrusted pull requests. Cache dependencies, not credentials.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draft a workflow with separate build and integration jobs.', 'Use least-privilege CI tokens, pin external actions and do not expose deployment secrets to untrusted pull requests. Cache dependencies, not credentials.', 'public class Main {
    public static void main(String[] args) {
        boolean compile=true, tests=false, scan=true; System.out.println(compile&&tests&&scan);
    }
}', 'false', 'Draft a workflow with separate build and integration jobs.', 'What is the purpose of a required CI check?', 'Prevent merging changes that fail configured checks','{"title": "CI workflows & quality gates", "stages": [{"label": "Commit", "note": "source change"}, {"label": "Build", "note": "compile"}, {"label": "Quality gate", "note": "tests and scans"}, {"label": "Result", "note": "merge decision"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('b5676c04-9f74-575c-9ffa-c55ae3068ea3', 'b075ce56-0679-57e3-aebc-10049e9e504a', 1, 'What is the purpose of a required CI check?', 'Prevent merging changes that fail configured checks', 'Expose production secrets to forks', 'Replace code review entirely', 'Automatically approve all pull requests', 0, 'Continuous integration runs repeatable checks for every proposed change. Gates may include compilation, tests, dependency scanning and artifact verification. Use least-privilege CI tokens, pin external actions and do not expose deployment secrets to untrusted pull requests. Cache dependencies, not credentials.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('49c7fed9-3408-54e9-beaa-e06791c1871b', 'b075ce56-0679-57e3-aebc-10049e9e504a', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'false', 'No console output', 'The program throws an exception', 1, 'The example prints false. A pull request builds Java 21, executes tests and blocks merging when required checks fail.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '0833466e-1380-58bb-b3c4-fe155ddfdf17'::uuid,id,'artifacts-sbom', 'Artifacts, SBOMs & supply chain', 'A build artifact is a packaged deliverable.', 5, 'ADVANCED', 40, 'Build Ci Cd', '## Core concept
A build artifact is a packaged deliverable. An SBOM inventories components; signing and provenance help verify origin and integrity.

## Engineering scenario
Build a jar once, store it by immutable digest and promote the same artifact through environments.

## How it works
- Build: immutable artifact
- Inventory: SBOM
- Attestation: provenance
- Deploy: verify digest

## Common pitfalls
An SBOM does not prove absence of vulnerabilities. Verify signatures and provenance plus scan dependencies; do not trust mutable tags alone.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Outline how to publish an artifact and record its SHA-256 digest.', 'An SBOM does not prove absence of vulnerabilities. Verify signatures and provenance plus scan dependencies; do not trust mutable tags alone.', 'public class Main {
    public static void main(String[] args) {
        var digest=java.util.HexFormat.of().formatHex(new byte[]{1,2,3}); System.out.println(digest);
    }
}', '010203', 'Outline how to publish an artifact and record its SHA-256 digest.', 'Why promote the same immutable artifact?', 'Avoid rebuilding different bytes for each environment','{"title": "Artifacts, SBOMs & supply chain", "stages": [{"label": "Build", "note": "immutable artifact"}, {"label": "Inventory", "note": "SBOM"}, {"label": "Attestation", "note": "provenance"}, {"label": "Deploy", "note": "verify digest"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('19adc543-4c4c-5c6f-809c-4c5923d39e04', '0833466e-1380-58bb-b3c4-fe155ddfdf17', 1, 'Why promote the same immutable artifact?', 'To eliminate all dependency risks', 'To hide commit identity', 'Avoid rebuilding different bytes for each environment', 'To disable artifact access controls', 2, 'A build artifact is a packaged deliverable. An SBOM inventories components; signing and provenance help verify origin and integrity. An SBOM does not prove absence of vulnerabilities. Verify signatures and provenance plus scan dependencies; do not trust mutable tags alone.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('1e46e5a8-a142-572f-a0fb-1726b268a597', '0833466e-1380-58bb-b3c4-fe155ddfdf17', 2, 'Predict the console output of the Java example (line breaks shown as /).', '010203', 'No console output', 'Compilation fails', 'The program throws an exception', 0, 'The example prints 010203. Build a jar once, store it by immutable digest and promote the same artifact through environments.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '1854f826-772b-5ec0-981e-f42d9b155b4f'::uuid,id,'deployment-strategies', 'Blue-green & canary deployments', 'Blue-green swaps traffic between two environments; canary gradually increases traffic to a new release as health indicators allow..', 6, 'ADVANCED', 40, 'Build Ci Cd', '## Core concept
Blue-green swaps traffic between two environments; canary gradually increases traffic to a new release as health indicators allow.

## Engineering scenario
A new API version starts at a small percentage of traffic, then receives more after error-rate and latency checks.

## How it works
- Stable: old release
- Canary: small traffic share
- Observe: health gate
- Promote or roll back: controlled decision

## Common pitfalls
Database changes must be compatible with both versions during rollout. Define rollback thresholds in advance; avoid relying on average latency alone.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Define an error-rate and latency rollback criterion for a canary.', 'Database changes must be compatible with both versions during rollout. Define rollback thresholds in advance; avoid relying on average latency alone.', 'public class Main {
    public static void main(String[] args) {
        int canary=10; boolean healthy=false; System.out.println(healthy?canary+20:0);
    }
}', '0', 'Define an error-rate and latency rollback criterion for a canary.', 'What is a canary deployment?', 'Progressive traffic exposure to a new version','{"title": "Blue-green & canary deployments", "stages": [{"label": "Stable", "note": "old release"}, {"label": "Canary", "note": "small traffic share"}, {"label": "Observe", "note": "health gate"}, {"label": "Promote or roll back", "note": "controlled decision"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('f4776ea8-7980-5b08-a365-f562845d458d', '1854f826-772b-5ec0-981e-f42d9b155b4f', 1, 'What is a canary deployment?', 'A database backup format', 'Rebuilding a release per request', 'Deleting the stable environment first', 'Progressive traffic exposure to a new version', 3, 'Blue-green swaps traffic between two environments; canary gradually increases traffic to a new release as health indicators allow. Database changes must be compatible with both versions during rollout. Define rollback thresholds in advance; avoid relying on average latency alone.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('5736cced-35a5-594f-bc7c-dcb8f054e0c1', '1854f826-772b-5ec0-981e-f42d9b155b4f', 2, 'Predict the console output of the Java example (line breaks shown as /).', '0', 'Compilation fails', 'No console output', 'The program throws an exception', 0, 'The example prints 0. A new API version starts at a small percentage of traffic, then receives more after error-rate and latency checks.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '4ce045fb-41d8-57f5-9e0f-0eef5f2d5744'::uuid,id,'configuration-secrets', 'Configuration, secrets & environments', 'Separate config from source and artifacts.', 7, 'INTERMEDIATE', 35, 'Build Ci Cd', '## Core concept
Separate config from source and artifacts. Inject environment-specific configuration and secrets from approved secret stores at runtime.

## Engineering scenario
A production database password is supplied by a secret manager; the same jar runs locally using separate credentials.

## How it works
- Artifact: same bytes
- Environment: non-secret config
- Secret store: scoped credentials
- Runtime: injected configuration

## Common pitfalls
Do not log secrets, store them in committed .env files or pass them in public build arguments. Rotate and audit access; detect leaked secrets quickly.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

List which settings should be secrets and which can be public config.', 'Do not log secrets, store them in committed .env files or pass them in public build arguments. Rotate and audit access; detect leaked secrets quickly.', 'public class Main {
    public static void main(String[] args) {
        var config=java.util.Map.of("mode","test"); System.out.println(config.getOrDefault("mode","dev"));
    }
}', 'test', 'List which settings should be secrets and which can be public config.', 'Where should production secrets be stored?', 'A controlled secret manager or equivalent protected runtime mechanism','{"title": "Configuration, secrets & environments", "stages": [{"label": "Artifact", "note": "same bytes"}, {"label": "Environment", "note": "non-secret config"}, {"label": "Secret store", "note": "scoped credentials"}, {"label": "Runtime", "note": "injected configuration"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('3d0e57e9-277a-5f01-8448-cd954e8537a8', '4ce045fb-41d8-57f5-9e0f-0eef5f2d5744', 1, 'Where should production secrets be stored?', 'Public repository README', 'Docker image history', 'A controlled secret manager or equivalent protected runtime mechanism', 'Frontend JavaScript bundle', 2, 'Separate config from source and artifacts. Inject environment-specific configuration and secrets from approved secret stores at runtime. Do not log secrets, store them in committed .env files or pass them in public build arguments. Rotate and audit access; detect leaked secrets quickly.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('aa40f893-6de8-5089-a8b3-21b53d2926c2', '4ce045fb-41d8-57f5-9e0f-0eef5f2d5744', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'No console output', 'test', 3, 'The example prints test. A production database password is supplied by a secret manager; the same jar runs locally using separate credentials.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8a5d094e-652a-5340-b9d3-007efcc62b35'::uuid,id,'release-rollback', 'Release management & rollback', 'A release associates a version, artifact identity and change history.', 8, 'ADVANCED', 35, 'Build Ci Cd', '## Core concept
A release associates a version, artifact identity and change history. A rollback restores a known-good runtime; data changes may require separate reconciliation.

## Engineering scenario
A release increases errors; restore the previous app image and evaluate compatibility with migrations already applied.

## How it works
- Version: audited release
- Deploy: new artifact
- Monitor: detect regression
- Restore: known good and compatible state

## Common pitfalls
Do not automatically reverse destructive schema migrations. Maintain backups, restore drills and an incident timeline; distinguish roll back from roll forward.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draft a rollback checklist including DB compatibility and health verification.', 'Do not automatically reverse destructive schema migrations. Maintain backups, restore drills and an incident timeline; distinguish roll back from roll forward.', 'public class Main {
    public static void main(String[] args) {
        var releases=java.util.List.of("v1","v2","v3"); System.out.println(releases.get(releases.size()-2));
    }
}', 'v2', 'Draft a rollback checklist including DB compatibility and health verification.', 'What must be checked before rolling back a service?', 'Compatibility with current schema and external contracts','{"title": "Release management & rollback", "stages": [{"label": "Version", "note": "audited release"}, {"label": "Deploy", "note": "new artifact"}, {"label": "Monitor", "note": "detect regression"}, {"label": "Restore", "note": "known good and compatible state"}]}'::jsonb FROM modules WHERE slug='build-ci-cd';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('54623de3-4f42-5b74-a2d8-0c5ff6980d1c', '8a5d094e-652a-5340-b9d3-007efcc62b35', 1, 'What must be checked before rolling back a service?', 'Whether the version name is shorter', 'Whether old code has the newest UI colors', 'Whether all logs were deleted', 'Compatibility with current schema and external contracts', 3, 'A release associates a version, artifact identity and change history. A rollback restores a known-good runtime; data changes may require separate reconciliation. Do not automatically reverse destructive schema migrations. Maintain backups, restore drills and an incident timeline; distinguish roll back from roll forward.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('91e8b5b7-41c1-5721-a83b-0b38cff1b39b', '8a5d094e-652a-5340-b9d3-007efcc62b35', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'v2', 'The program throws an exception', 'Compilation fails', 1, 'The example prints v2. A release increases errors; restore the previous app image and evaluate compatibility with migrations already applied.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'a2c7292b-b58c-541d-91c0-e83aedf4609b'::uuid,id,'docker-images', 'Docker images, layers & builds', 'A container image packages application files and runtime dependencies in immutable filesystem layers.', 2, 'INTERMEDIATE', 35, 'Containers', '## Core concept
A container image packages application files and runtime dependencies in immutable filesystem layers. A Dockerfile describes build steps; multi-stage builds leave build tools out of the runtime image.

## Engineering scenario
Compile a Java jar in a Maven build stage, then copy only the jar into a Java 21 runtime with a non-root user.

## How it works
- Source: application code
- Build stage: compile artifact
- Runtime stage: copy jar only
- Image: immutable deployable

## Common pitfalls
Do not bake secrets into image layers. Pin and update base images, use .dockerignore, and scan the final image. A container is not a security boundary equal to a VM.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draft a two-stage Dockerfile with a non-root runtime user.', 'Do not bake secrets into image layers. Pin and update base images, use .dockerignore, and scan the final image. A container is not a security boundary equal to a VM.', 'public class Main {
    public static void main(String[] args) {
        var layers=java.util.List.of("jdk","app.jar"); System.out.println(layers.getLast());
    }
}', 'app.jar', 'Draft a two-stage Dockerfile with a non-root runtime user.', 'What is the aim of a multi-stage build?', 'Keep build-time dependencies out of the runtime image','{"title": "Docker images, layers & builds", "stages": [{"label": "Source", "note": "application code"}, {"label": "Build stage", "note": "compile artifact"}, {"label": "Runtime stage", "note": "copy jar only"}, {"label": "Image", "note": "immutable deployable"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('b5ca1551-ec52-5d7b-a850-7c6b5a5be440', 'a2c7292b-b58c-541d-91c0-e83aedf4609b', 1, 'What is the aim of a multi-stage build?', 'Disable artifact caching', 'Run several production kernels inside one image', 'Embed environment passwords', 'Keep build-time dependencies out of the runtime image', 3, 'A container image packages application files and runtime dependencies in immutable filesystem layers. A Dockerfile describes build steps; multi-stage builds leave build tools out of the runtime image. Do not bake secrets into image layers. Pin and update base images, use .dockerignore, and scan the final image. A container is not a security boundary equal to a VM.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('9b241ac9-f42f-5d84-b153-a6f491b1c14b', 'a2c7292b-b58c-541d-91c0-e83aedf4609b', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'app.jar', 'No console output', 'The program throws an exception', 'Compilation fails', 0, 'The example prints app.jar. Compile a Java jar in a Maven build stage, then copy only the jar into a Java 21 runtime with a non-root user.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '2499c212-e4e3-59a1-b786-179c49a6ff0e'::uuid,id,'container-network', 'Container networking & volumes', 'Container networks provide communication and DNS within a configured network.', 3, 'INTERMEDIATE', 35, 'Containers', '## Core concept
Container networks provide communication and DNS within a configured network. Port publishing exposes a service to the host; volumes persist data outside a container lifecycle.

## Engineering scenario
The API connects to postgres:5432 inside Compose; a developer connects to a published localhost port instead.

## How it works
- Host: published port
- API container: service DNS
- DB container: internal network
- Volume: persisted DB files

## Common pitfalls
localhost in the API container means that container, not the database. Avoid exposing databases publicly; back up volumes separately.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draw a Compose topology and identify which ports need host publishing.', 'localhost in the API container means that container, not the database. Avoid exposing databases publicly; back up volumes separately.', 'public class Main {
    public static void main(String[] args) {
        var hosts=java.util.Map.of("db","postgres:5432"); System.out.println(hosts.get("db"));
    }
}', 'postgres:5432', 'Draw a Compose topology and identify which ports need host publishing.', 'What does localhost inside a container refer to?', 'That container''s own network namespace by default','{"title": "Container networking & volumes", "stages": [{"label": "Host", "note": "published port"}, {"label": "API container", "note": "service DNS"}, {"label": "DB container", "note": "internal network"}, {"label": "Volume", "note": "persisted DB files"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('d53b503b-4fbb-5152-9c2d-8b725faae249', '2499c212-e4e3-59a1-b786-179c49a6ff0e', 1, 'What does localhost inside a container refer to?', 'Every container in the project', 'Always the PostgreSQL service', 'Always the Docker host', 'That container''s own network namespace by default', 3, 'Container networks provide communication and DNS within a configured network. Port publishing exposes a service to the host; volumes persist data outside a container lifecycle. localhost in the API container means that container, not the database. Avoid exposing databases publicly; back up volumes separately.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e8f8ab83-8663-5a76-a98c-996d96cfa495', '2499c212-e4e3-59a1-b786-179c49a6ff0e', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'Compilation fails', 'postgres:5432', 3, 'The example prints postgres:5432. The API connects to postgres:5432 inside Compose; a developer connects to a published localhost port instead.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '234254a6-4fa4-58a4-a52a-e9178f2accda'::uuid,id,'kubernetes-workloads', 'Kubernetes pods, deployments & services', 'A Pod runs one or more closely coupled containers.', 4, 'ADVANCED', 45, 'Containers', '## Core concept
A Pod runs one or more closely coupled containers. A Deployment manages replica sets and rolling updates. A Service offers stable discovery and load distribution to selected pods.

## Engineering scenario
Three API replicas are behind a Service; a rolling update replaces pods while respecting readiness.

## How it works
- Deployment: desired replicas
- ReplicaSet: reconcile pods
- Pods: application instances
- Service: stable endpoint

## Common pitfalls
Pods are replaceable; do not store permanent state on their ephemeral filesystem. Labels and selectors must match. Define resource and rollout constraints.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch Deployment and Service manifests with matching labels.', 'Pods are replaceable; do not store permanent state on their ephemeral filesystem. Labels and selectors must match. Define resource and rollout constraints.', 'public class Main {
    public static void main(String[] args) {
        int desired=3, ready=2; System.out.println(desired-ready);
    }
}', '1', 'Sketch Deployment and Service manifests with matching labels.', 'What provides a stable endpoint for changing pods?', 'Service','{"title": "Kubernetes pods, deployments & services", "stages": [{"label": "Deployment", "note": "desired replicas"}, {"label": "ReplicaSet", "note": "reconcile pods"}, {"label": "Pods", "note": "application instances"}, {"label": "Service", "note": "stable endpoint"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('878c25be-854d-57b9-81d3-d6f50f10182c', '234254a6-4fa4-58a4-a52a-e9178f2accda', 1, 'What provides a stable endpoint for changing pods?', 'Pod UID', 'A Docker image tag', 'Local temp file', 'Service', 3, 'A Pod runs one or more closely coupled containers. A Deployment manages replica sets and rolling updates. A Service offers stable discovery and load distribution to selected pods. Pods are replaceable; do not store permanent state on their ephemeral filesystem. Labels and selectors must match. Define resource and rollout constraints.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('64a055b0-c376-5469-a203-2b065273b4b4', '234254a6-4fa4-58a4-a52a-e9178f2accda', 2, 'Predict the console output of the Java example (line breaks shown as /).', '1', 'The program throws an exception', 'No console output', 'Compilation fails', 0, 'The example prints 1. Three API replicas are behind a Service; a rolling update replaces pods while respecting readiness.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '9008a1dc-12d3-5b7d-9eb6-022d8491226b'::uuid,id,'kubernetes-health', 'Probes, resources & scaling', 'Readiness controls traffic eligibility, liveness detects stuck processes, and startup probes allow slow startup.', 5, 'ADVANCED', 40, 'Containers', '## Core concept
Readiness controls traffic eligibility, liveness detects stuck processes, and startup probes allow slow startup. Requests inform scheduling and limits constrain runtime resources.

## Engineering scenario
A Java app warms caches before accepting traffic; configure readiness separately from basic process liveness.

## How it works
- Startup: wait for initialization
- Readiness: accept traffic
- Liveness: detect stuck process
- Autoscaler: adjust replicas

## Common pitfalls
Do not restart healthy apps because a temporary external dependency is down. CPU throttling and OOM kills can look like app latency. Autoscale using workload-relevant measures.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design separate readiness and liveness checks for an API.', 'Do not restart healthy apps because a temporary external dependency is down. CPU throttling and OOM kills can look like app latency. Autoscale using workload-relevant measures.', 'public class Main {
    public static void main(String[] args) {
        boolean initialized=true,dbReady=false; System.out.println(initialized&&dbReady);
    }
}', 'false', 'Design separate readiness and liveness checks for an API.', 'Which probe primarily controls Service traffic eligibility?', 'Readiness probe','{"title": "Probes, resources & scaling", "stages": [{"label": "Startup", "note": "wait for initialization"}, {"label": "Readiness", "note": "accept traffic"}, {"label": "Liveness", "note": "detect stuck process"}, {"label": "Autoscaler", "note": "adjust replicas"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('870d289a-b9d6-55a6-a80c-fd5b410f7083', '9008a1dc-12d3-5b7d-9eb6-022d8491226b', 1, 'Which probe primarily controls Service traffic eligibility?', 'Container build step', 'Liveness probe', 'Readiness probe', 'Image scan', 2, 'Readiness controls traffic eligibility, liveness detects stuck processes, and startup probes allow slow startup. Requests inform scheduling and limits constrain runtime resources. Do not restart healthy apps because a temporary external dependency is down. CPU throttling and OOM kills can look like app latency. Autoscale using workload-relevant measures.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('88d4e68b-dc95-56d6-ac46-4771099e991b', '9008a1dc-12d3-5b7d-9eb6-022d8491226b', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Compilation fails', 'The program throws an exception', 'false', 3, 'The example prints false. A Java app warms caches before accepting traffic; configure readiness separately from basic process liveness.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '779afbda-5ca6-52b3-95ad-9f3eb19dc7dc'::uuid,id,'kubernetes-configuration', 'ConfigMaps, secrets & persistent state', 'ConfigMaps hold non-sensitive configuration; Secrets hold sensitive values and need appropriate encryption/access control.', 6, 'ADVANCED', 40, 'Containers', '## Core concept
ConfigMaps hold non-sensitive configuration; Secrets hold sensitive values and need appropriate encryption/access control. PersistentVolumeClaims request durable storage.

## Engineering scenario
An application reads its database endpoint from a ConfigMap and a credential from a Secret; the database uses managed durable storage.

## How it works
- ConfigMap: public settings
- Secret: protected values
- Pod: injected settings
- PVC: durable volume

## Common pitfalls
Base64 encoding is not encryption. Limit access with RBAC, avoid leaking secret values in logs, and test storage failure and restore.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Choose where app config, credentials and database files belong.', 'Base64 encoding is not encryption. Limit access with RBAC, avoid leaking secret values in logs, and test storage failure and restore.', 'public class Main {
    public static void main(String[] args) {
        var configuration=java.util.Map.of("region","us-east-1"); System.out.println(configuration.get("region"));
    }
}', 'us-east-1', 'Choose where app config, credentials and database files belong.', 'Does Kubernetes Secret base64 encoding encrypt data?', 'No, base64 is encoding','{"title": "ConfigMaps, secrets & persistent state", "stages": [{"label": "ConfigMap", "note": "public settings"}, {"label": "Secret", "note": "protected values"}, {"label": "Pod", "note": "injected settings"}, {"label": "PVC", "note": "durable volume"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('5346331f-deda-5399-889f-a964b947796b', '779afbda-5ca6-52b3-95ad-9f3eb19dc7dc', 1, 'Does Kubernetes Secret base64 encoding encrypt data?', 'Yes, always with AES', 'No, base64 is encoding', 'Yes, because values cannot be decoded', 'Only if the name contains secret', 1, 'ConfigMaps hold non-sensitive configuration; Secrets hold sensitive values and need appropriate encryption/access control. PersistentVolumeClaims request durable storage. Base64 encoding is not encryption. Limit access with RBAC, avoid leaking secret values in logs, and test storage failure and restore.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('86622ef1-21f5-519c-974c-fd7a1d67d39a', '779afbda-5ca6-52b3-95ad-9f3eb19dc7dc', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'us-east-1', 'The program throws an exception', 'No console output', 'Compilation fails', 0, 'The example prints us-east-1. An application reads its database endpoint from a ConfigMap and a credential from a Secret; the database uses managed durable storage.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '9fa8aad9-46a2-5671-8c7d-9adbc8201416'::uuid,id,'container-security', 'Container isolation & hardening', 'Containers isolate workloads with operating-system mechanisms.', 7, 'ADVANCED', 40, 'Containers', '## Core concept
Containers isolate workloads with operating-system mechanisms. Defense in depth includes non-root users, dropped capabilities, read-only filesystems, network policy and patched hosts.

## Engineering scenario
Run the API with only required write paths and no Docker socket; enforce limited egress to dependencies.

## How it works
- Host: kernel boundary
- Namespace: isolated view
- Capabilities: narrowed privilege
- Policy: restricted network/filesystem

## Common pitfalls
A privileged container or mounted Docker socket can undermine isolation. Do not execute untrusted code in the same trust boundary as the academy API.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

List privileges needed by an HTTP API and remove everything else.', 'A privileged container or mounted Docker socket can undermine isolation. Do not execute untrusted code in the same trust boundary as the academy API.', 'public class Main {
    public static void main(String[] args) {
        var needed=java.util.Set.of("read-config","write-temp"); System.out.println(needed.contains("admin"));
    }
}', 'false', 'List privileges needed by an HTTP API and remove everything else.', 'Why avoid mounting the Docker socket into an app?', 'It can grant extensive control over the host''s containers','{"title": "Container isolation & hardening", "stages": [{"label": "Host", "note": "kernel boundary"}, {"label": "Namespace", "note": "isolated view"}, {"label": "Capabilities", "note": "narrowed privilege"}, {"label": "Policy", "note": "restricted network/filesystem"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('aee67295-db36-503f-a450-00aac2560301', '9fa8aad9-46a2-5671-8c7d-9adbc8201416', 1, 'Why avoid mounting the Docker socket into an app?', 'It always makes Java slower', 'It disables container logging', 'It prohibits HTTP connections', 'It can grant extensive control over the host''s containers', 3, 'Containers isolate workloads with operating-system mechanisms. Defense in depth includes non-root users, dropped capabilities, read-only filesystems, network policy and patched hosts. A privileged container or mounted Docker socket can undermine isolation. Do not execute untrusted code in the same trust boundary as the academy API.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('5cf4b195-ef2a-5fbb-96b5-2eb2156483da', '9fa8aad9-46a2-5671-8c7d-9adbc8201416', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'Compilation fails', 'false', 3, 'The example prints false. Run the API with only required write paths and no Docker socket; enforce limited egress to dependencies.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '4dff2a53-17a0-5aab-9a95-17cbbcea7a32'::uuid,id,'kubernetes-rollout', 'Rollouts, ingress & operational troubleshooting', 'Ingress or Gateway configuration routes external HTTP traffic; Deployments reconcile replicas during rollout.', 8, 'ADVANCED', 40, 'Containers', '## Core concept
Ingress or Gateway configuration routes external HTTP traffic; Deployments reconcile replicas during rollout. Events, descriptions and logs reveal scheduling and runtime failures.

## Engineering scenario
A rollout stalls because a new pod never becomes ready; inspect events and probes rather than forcing all old pods away.

## How it works
- Client: external request
- Gateway: routing rule
- Service: select endpoints
- Pod: readiness and logs

## Common pitfalls
Ingress needs a compatible controller; a manifest alone does not create routing. Preserve evidence during incidents and check service endpoints before blaming DNS.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Create a troubleshooting checklist for a 503 during rollout.', 'Ingress needs a compatible controller; a manifest alone does not create routing. Preserve evidence during incidents and check service endpoints before blaming DNS.', 'public class Main {
    public static void main(String[] args) {
        var status=java.util.List.of("ready","ready","pending"); System.out.println(status.stream().filter("ready"::equals).count());
    }
}', '2', 'Create a troubleshooting checklist for a 503 during rollout.', 'What should you inspect first when a rollout stalls?', 'Pod events and readiness status','{"title": "Rollouts, ingress & operational troubleshooting", "stages": [{"label": "Client", "note": "external request"}, {"label": "Gateway", "note": "routing rule"}, {"label": "Service", "note": "select endpoints"}, {"label": "Pod", "note": "readiness and logs"}]}'::jsonb FROM modules WHERE slug='containers';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('fffdc2aa-ca34-5bb9-ac5f-ddd104eb6d38', '4dff2a53-17a0-5aab-9a95-17cbbcea7a32', 1, 'What should you inspect first when a rollout stalls?', 'Disable every probe permanently', 'Delete the namespace', 'Pod events and readiness status', 'Rotate all unrelated passwords', 2, 'Ingress or Gateway configuration routes external HTTP traffic; Deployments reconcile replicas during rollout. Events, descriptions and logs reveal scheduling and runtime failures. Ingress needs a compatible controller; a manifest alone does not create routing. Preserve evidence during incidents and check service endpoints before blaming DNS.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('32503d4b-8047-591c-a866-90685a48aa3f', '4dff2a53-17a0-5aab-9a95-17cbbcea7a32', 2, 'Predict the console output of the Java example (line breaks shown as /).', '2', 'Compilation fails', 'The program throws an exception', 'No console output', 0, 'The example prints 2. A rollout stalls because a new pod never becomes ready; inspect events and probes rather than forcing all old pods away.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '48a4463d-fb30-562a-ba13-521f127aeba6'::uuid,id,'iam-networking', 'IAM, VPCs & least privilege', 'IAM policies govern allowed actions against resources.', 2, 'ADVANCED', 40, 'Cloud Aws', '## Core concept
IAM policies govern allowed actions against resources. VPC networking uses subnets, route tables and security groups to control connectivity.

## Engineering scenario
An API in private subnets uses an IAM role to access one S3 prefix and reaches its database through restricted security-group rules.

## How it works
- Role: temporary identity
- IAM: allow authorized action
- Network: route and security group
- Resource: scoped access

## Common pitfalls
Identity permission and network reachability are separate controls. Avoid broad wildcard permissions, long-lived access keys and public DB ingress.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design a role and security group for a read-only document API.', 'Identity permission and network reachability are separate controls. Avoid broad wildcard permissions, long-lived access keys and public DB ingress.', 'public class Main {
    public static void main(String[] args) {
        var allowed=java.util.Set.of("s3:GetObject"); System.out.println(allowed.contains("s3:DeleteObject"));
    }
}', 'false', 'Design a role and security group for a read-only document API.', 'What is least privilege?', 'Grant only actions and resources required for the task','{"title": "IAM, VPCs & least privilege", "stages": [{"label": "Role", "note": "temporary identity"}, {"label": "IAM", "note": "allow authorized action"}, {"label": "Network", "note": "route and security group"}, {"label": "Resource", "note": "scoped access"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('d41a06fd-91ad-5448-8d9b-b35749e94423', '48a4463d-fb30-562a-ba13-521f127aeba6', 1, 'What is least privilege?', 'Grant administrator access to all workloads', 'Use one shared root credential', 'Allow every inbound port', 'Grant only actions and resources required for the task', 3, 'IAM policies govern allowed actions against resources. VPC networking uses subnets, route tables and security groups to control connectivity. Identity permission and network reachability are separate controls. Avoid broad wildcard permissions, long-lived access keys and public DB ingress.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e4c4949d-262b-5875-b4f9-9f906f3be2fb', '48a4463d-fb30-562a-ba13-521f127aeba6', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'false', 'Compilation fails', 'The program throws an exception', 'No console output', 0, 'The example prints false. An API in private subnets uses an IAM role to access one S3 prefix and reaches its database through restricted security-group rules.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '65212be0-747a-5f43-912f-4adb7cbf05bf'::uuid,id,'aws-compute', 'Compute choices: EC2, ECS, EKS & Lambda', 'EC2 exposes virtual servers, ECS manages containers, EKS offers managed Kubernetes control plane, and Lambda invokes functions on demand with runtime limits..', 3, 'ADVANCED', 40, 'Cloud Aws', '## Core concept
EC2 exposes virtual servers, ECS manages containers, EKS offers managed Kubernetes control plane, and Lambda invokes functions on demand with runtime limits.

## Engineering scenario
Choose ECS for a conventional long-running container API, Lambda for suitable event-triggered work, or EKS when Kubernetes capabilities justify complexity.

## How it works
- Workload: requirements
- Compute: choose operating model
- Scaling: match traffic
- Operations: own remaining responsibilities

## Common pitfalls
Managed control planes do not eliminate security, scaling or cost decisions. Check execution duration, cold-start behavior and operational requirements.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Compare two compute choices for a Java service with steady traffic.', 'Managed control planes do not eliminate security, scaling or cost decisions. Check execution duration, cold-start behavior and operational requirements.', 'public class Main {
    public static void main(String[] args) {
        String workload="long-running container"; System.out.println(workload.contains("container")?"container service":"evaluate functions");
    }
}', 'container service', 'Compare two compute choices for a Java service with steady traffic.', 'Which service provides managed Kubernetes control plane?', 'Amazon EKS','{"title": "Compute choices: EC2, ECS, EKS & Lambda", "stages": [{"label": "Workload", "note": "requirements"}, {"label": "Compute", "note": "choose operating model"}, {"label": "Scaling", "note": "match traffic"}, {"label": "Operations", "note": "own remaining responsibilities"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('945dcc07-c479-5e32-8632-5b5247fe9ca8', '65212be0-747a-5f43-912f-4adb7cbf05bf', 1, 'Which service provides managed Kubernetes control plane?', 'Amazon EKS', 'Amazon RDS', 'Amazon Route 53', 'Amazon S3', 0, 'EC2 exposes virtual servers, ECS manages containers, EKS offers managed Kubernetes control plane, and Lambda invokes functions on demand with runtime limits. Managed control planes do not eliminate security, scaling or cost decisions. Check execution duration, cold-start behavior and operational requirements.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('57b1aedc-b75f-5dfd-9730-9a19d84fdc4b', '65212be0-747a-5f43-912f-4adb7cbf05bf', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'container service', 'Compilation fails', 2, 'The example prints container service. Choose ECS for a conventional long-running container API, Lambda for suitable event-triggered work, or EKS when Kubernetes capabilities justify complexity.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '71c5dd9c-7c10-5404-82d3-9457f619591a'::uuid,id,'aws-storage', 'S3, EBS & EFS storage', 'S3 is object storage; EBS supplies block volumes attached to compute under service constraints; EFS is a shared file system for supported clients..', 4, 'INTERMEDIATE', 35, 'Cloud Aws', '## Core concept
S3 is object storage; EBS supplies block volumes attached to compute under service constraints; EFS is a shared file system for supported clients.

## Engineering scenario
Store generated reports as S3 objects; use an appropriate managed persistent volume for a database rather than relying on a container''s local disk.

## How it works
- Application: report
- Object key: identify data
- S3: durable objects
- Client: authorized retrieval

## Common pitfalls
Object keys are not ordinary POSIX paths. Use scoped presigned URLs when appropriate, encryption, versioning and lifecycle rules; avoid public buckets by default.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Compare storage choices for reports and shared POSIX files.', 'Object keys are not ordinary POSIX paths. Use scoped presigned URLs when appropriate, encryption, versioning and lifecycle rules; avoid public buckets by default.', 'public class Main {
    public static void main(String[] args) {
        String key="reports/2025/order-42.json"; System.out.println(key.substring(key.lastIndexOf(''/'')+1));
    }
}', 'order-42.json', 'Compare storage choices for reports and shared POSIX files.', 'Which service is object storage?', 'Amazon S3','{"title": "S3, EBS & EFS storage", "stages": [{"label": "Application", "note": "report"}, {"label": "Object key", "note": "identify data"}, {"label": "S3", "note": "durable objects"}, {"label": "Client", "note": "authorized retrieval"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('80f03c69-9689-53a5-a2e3-620d9a68d33b', '71c5dd9c-7c10-5404-82d3-9457f619591a', 1, 'Which service is object storage?', 'Amazon EBS', 'Amazon EC2', 'Amazon S3', 'Amazon EFS', 2, 'S3 is object storage; EBS supplies block volumes attached to compute under service constraints; EFS is a shared file system for supported clients. Object keys are not ordinary POSIX paths. Use scoped presigned URLs when appropriate, encryption, versioning and lifecycle rules; avoid public buckets by default.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('fad6e9f8-e5c8-5778-8cf4-94a5a72fa1dc', '71c5dd9c-7c10-5404-82d3-9457f619591a', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'Compilation fails', 'order-42.json', 3, 'The example prints order-42.json. Store generated reports as S3 objects; use an appropriate managed persistent volume for a database rather than relying on a container''s local disk.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '871bdc84-a249-50bc-b803-e72d130452a6'::uuid,id,'aws-database-cache', 'RDS, DynamoDB & caching trade-offs', 'RDS manages relational database infrastructure; DynamoDB provides managed key-value/document access patterns.', 5, 'ADVANCED', 45, 'Cloud Aws', '## Core concept
RDS manages relational database infrastructure; DynamoDB provides managed key-value/document access patterns. ElastiCache can accelerate selected repeated reads.

## Engineering scenario
Use RDS PostgreSQL for transactional orders; cache a frequently read product catalog with a clear invalidation plan.

## How it works
- Request: lookup
- Cache: hit or miss
- Database: source of truth
- Populate: bounded TTL

## Common pitfalls
A cache is not an authoritative store unless designed as such. DynamoDB modeling starts from access patterns; relational joins and constraints differ.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design cache keys and invalidation for product changes.', 'A cache is not an authoritative store unless designed as such. DynamoDB modeling starts from access patterns; relational joins and constraints differ.', 'public class Main {
    public static void main(String[] args) {
        var cache=new java.util.HashMap<String,String>(); cache.put("42","available"); System.out.println(cache.getOrDefault("42","miss"));
    }
}', 'available', 'Design cache keys and invalidation for product changes.', 'What is usually the authoritative store in cache-aside?', 'The underlying database','{"title": "RDS, DynamoDB & caching trade-offs", "stages": [{"label": "Request", "note": "lookup"}, {"label": "Cache", "note": "hit or miss"}, {"label": "Database", "note": "source of truth"}, {"label": "Populate", "note": "bounded TTL"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('27e57031-2dbe-54ac-b452-e4ec5a4bbafb', '871bdc84-a249-50bc-b803-e72d130452a6', 1, 'What is usually the authoritative store in cache-aside?', 'Every expired cache entry', 'Any browser cache', 'The underlying database', 'The load balancer', 2, 'RDS manages relational database infrastructure; DynamoDB provides managed key-value/document access patterns. ElastiCache can accelerate selected repeated reads. A cache is not an authoritative store unless designed as such. DynamoDB modeling starts from access patterns; relational joins and constraints differ.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('aca89999-f927-51d0-8fe4-a6b5102cc829', '871bdc84-a249-50bc-b803-e72d130452a6', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'available', 'No console output', 'The program throws an exception', 'Compilation fails', 0, 'The example prints available. Use RDS PostgreSQL for transactional orders; cache a frequently read product catalog with a clear invalidation plan.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'dae30465-3b44-5ab8-ad55-c988c3dc1324'::uuid,id,'aws-messaging', 'SQS, SNS & EventBridge', 'SQS queues buffer messages for consumers; SNS provides topic-based fan-out; EventBridge routes events based on rules and buses..', 6, 'ADVANCED', 40, 'Cloud Aws', '## Core concept
SQS queues buffer messages for consumers; SNS provides topic-based fan-out; EventBridge routes events based on rules and buses.

## Engineering scenario
Publish an order event to a topic or bus and deliver copies into independent fulfillment and analytics queues.

## How it works
- Producer: business event
- Topic/bus: route
- Queues: buffer per consumer
- Workers: process independently

## Common pitfalls
Different modes have different ordering and duplication semantics. Set visibility timeout to appropriate processing duration and handle redelivery idempotently.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch SNS-to-SQS fan-out with independent retry handling.', 'Different modes have different ordering and duplication semantics. Set visibility timeout to appropriate processing duration and handle redelivery idempotently.', 'public class Main {
    public static void main(String[] args) {
        var subscribers=java.util.List.of("billing","shipping"); for(String s:subscribers)System.out.println(s+":order");
    }
}', 'billing:order
shipping:order', 'Sketch SNS-to-SQS fan-out with independent retry handling.', 'What is SQS primarily designed to provide?', 'A managed message queue','{"title": "SQS, SNS & EventBridge", "stages": [{"label": "Producer", "note": "business event"}, {"label": "Topic/bus", "note": "route"}, {"label": "Queues", "note": "buffer per consumer"}, {"label": "Workers", "note": "process independently"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('3a65da89-2a5d-5d40-b27f-80c58326be8d', 'dae30465-3b44-5ab8-ad55-c988c3dc1324', 1, 'What is SQS primarily designed to provide?', 'A managed message queue', 'A relational SQL engine', 'A container registry', 'A CDN for static files', 0, 'SQS queues buffer messages for consumers; SNS provides topic-based fan-out; EventBridge routes events based on rules and buses. Different modes have different ordering and duplication semantics. Set visibility timeout to appropriate processing duration and handle redelivery idempotently.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('f408b176-493d-5728-8ccd-3d73b4ac6149', 'dae30465-3b44-5ab8-ad55-c988c3dc1324', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'billing:order / shipping:order', 'The program throws an exception', 'Compilation fails', 1, 'The example prints billing:order / shipping:order. Publish an order event to a topic or bus and deliver copies into independent fulfillment and analytics queues.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '59fa362b-8031-567b-8723-fae3ea7619b5'::uuid,id,'aws-observability', 'CloudWatch, traces & cost controls', 'Cloud telemetry includes metrics, logs and traces.', 7, 'ADVANCED', 40, 'Cloud Aws', '## Core concept
Cloud telemetry includes metrics, logs and traces. Alarms detect meaningful thresholds; budgets and tags help track spending but do not replace engineering limits.

## Engineering scenario
Alert on rising API error rate and p95 latency; correlate logs with trace IDs and manage retention to control cost.

## How it works
- Service: emit signals
- CloudWatch: collect metrics/logs
- Alarm: threshold
- Operator: investigate and act

## Common pitfalls
Avoid high-cardinality metric labels and sensitive data in log events. Configure alarms with actionable thresholds and ownership.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Define an actionable alarm and a log-retention policy for an API.', 'Avoid high-cardinality metric labels and sensitive data in log events. Configure alarms with actionable thresholds and ownership.', 'public class Main {
    public static void main(String[] args) {
        int errors=5,requests=100; System.out.println(errors*100/requests+"%");
    }
}', '5%', 'Define an actionable alarm and a log-retention policy for an API.', 'Why limit metric-label cardinality?', 'Control time-series volume and operational cost','{"title": "CloudWatch, traces & cost controls", "stages": [{"label": "Service", "note": "emit signals"}, {"label": "CloudWatch", "note": "collect metrics/logs"}, {"label": "Alarm", "note": "threshold"}, {"label": "Operator", "note": "investigate and act"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('f75d2574-d65a-56c8-93ba-0277acb654f0', '59fa362b-8031-567b-8723-fae3ea7619b5', 1, 'Why limit metric-label cardinality?', 'To stop requests from using TLS', 'To remove the need for monitoring', 'To prevent all logs from being collected', 'Control time-series volume and operational cost', 3, 'Cloud telemetry includes metrics, logs and traces. Alarms detect meaningful thresholds; budgets and tags help track spending but do not replace engineering limits. Avoid high-cardinality metric labels and sensitive data in log events. Configure alarms with actionable thresholds and ownership.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('8d645d11-11c4-55db-8cda-458993dc1343', '59fa362b-8031-567b-8723-fae3ea7619b5', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', '5%', 'No console output', 'Compilation fails', 1, 'The example prints 5%. Alert on rising API error rate and p95 latency; correlate logs with trace IDs and manage retention to control cost.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '6d0e5712-fc76-590d-868d-e10fcda8d06a'::uuid,id,'aws-ha-resilience', 'High availability, recovery & architecture', 'Availability uses redundant components across failure domains.', 8, 'ADVANCED', 45, 'Cloud Aws', '## Core concept
Availability uses redundant components across failure domains. RTO describes recovery-time objectives; RPO describes acceptable data-loss intervals.

## Engineering scenario
Deploy stateless replicas across availability zones with a database recovery plan; exercise failover and verify service behavior.

## How it works
- Client: load balanced traffic
- Zone A: healthy replica
- Zone B: alternate replica
- Recovery plan: restore within objectives

## Common pitfalls
Redundancy alone is not disaster recovery. Test backups, dependency failures and region-specific assumptions; design within budget and requirements.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Define RTO and RPO for a personal learning platform, and a restore exercise.', 'Redundancy alone is not disaster recovery. Test backups, dependency failures and region-specific assumptions; design within budget and requirements.', 'public class Main {
    public static void main(String[] args) {
        int targetMinutes=15, actualMinutes=12; System.out.println(actualMinutes<=targetMinutes);
    }
}', 'true', 'Define RTO and RPO for a personal learning platform, and a restore exercise.', 'What does RPO describe?', 'Acceptable amount of data loss measured in time','{"title": "High availability, recovery & architecture", "stages": [{"label": "Client", "note": "load balanced traffic"}, {"label": "Zone A", "note": "healthy replica"}, {"label": "Zone B", "note": "alternate replica"}, {"label": "Recovery plan", "note": "restore within objectives"}]}'::jsonb FROM modules WHERE slug='cloud-aws';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('a3b5e5b1-a3ee-5804-bd87-006880230fe8', '6d0e5712-fc76-590d-868d-e10fcda8d06a', 1, 'What does RPO describe?', 'Acceptable amount of data loss measured in time', 'Required CPU cores per instance', 'Maximum request payload', 'How long a developer may work', 0, 'Availability uses redundant components across failure domains. RTO describes recovery-time objectives; RPO describes acceptable data-loss intervals. Redundancy alone is not disaster recovery. Test backups, dependency failures and region-specific assumptions; design within budget and requirements.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('49050243-f785-5565-be32-cc846e4dfc81', '6d0e5712-fc76-590d-868d-e10fcda8d06a', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'No console output', 'true', 'Compilation fails', 2, 'The example prints true. Deploy stateless replicas across availability zones with a database recovery plan; exercise failover and verify service behavior.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'ef4cdd3c-3ef4-5a90-bfe6-c161b296fe33'::uuid,id,'solid-composition', 'SOLID principles & composition', 'SOLID is a set of design heuristics for maintainable boundaries.', 2, 'INTERMEDIATE', 40, 'Design System', '## Core concept
SOLID is a set of design heuristics for maintainable boundaries. Depend on focused abstractions; prefer composition when behavior varies independently.

## Engineering scenario
An order service depends on a PaymentPort; a test supplies a fake and production supplies a real adapter.

## How it works
- Order service: domain workflow
- Port: stable interface
- Adapter: provider implementation
- Test: fake adapter

## Common pitfalls
Do not add interfaces mechanically for every class. Keep module boundaries explicit, use abstractions for genuine variation, and avoid excessive indirection.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Extract a payment interface from a tightly coupled service.', 'Do not add interfaces mechanically for every class. Keep module boundaries explicit, use abstractions for genuine variation, and avoid excessive indirection.', 'public class Main {
    public static void main(String[] args) {
        java.util.function.IntUnaryOperator fee=n->n+2; System.out.println(fee.applyAsInt(10));
    }
}', '12', 'Extract a payment interface from a tightly coupled service.', 'What does dependency inversion encourage?', 'Depend on abstractions rather than concrete implementation details','{"title": "SOLID principles & composition", "stages": [{"label": "Order service", "note": "domain workflow"}, {"label": "Port", "note": "stable interface"}, {"label": "Adapter", "note": "provider implementation"}, {"label": "Test", "note": "fake adapter"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e61fe1ee-6fd4-5a8e-85f7-feec19a46b3b', 'ef4cdd3c-3ef4-5a90-bfe6-c161b296fe33', 1, 'What does dependency inversion encourage?', 'Depend on abstractions rather than concrete implementation details', 'Avoid all data validation', 'Depend directly on every database vendor', 'Replace constructors with global state', 0, 'SOLID is a set of design heuristics for maintainable boundaries. Depend on focused abstractions; prefer composition when behavior varies independently. Do not add interfaces mechanically for every class. Keep module boundaries explicit, use abstractions for genuine variation, and avoid excessive indirection.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('17edbdfd-4d40-5635-b984-aa9ae442d438', 'ef4cdd3c-3ef4-5a90-bfe6-c161b296fe33', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', '12', 'Compilation fails', 'The program throws an exception', 1, 'The example prints 12. An order service depends on a PaymentPort; a test supplies a fake and production supplies a real adapter.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '0adcd1d9-ed8d-53cd-9544-aadfd1a89ec3'::uuid,id,'factory-builder', 'Factory & Builder patterns', 'Factories centralize construction choices; builders make complex configuration readable and can validate invariants at construction..', 3, 'INTERMEDIATE', 35, 'Design System', '## Core concept
Factories centralize construction choices; builders make complex configuration readable and can validate invariants at construction.

## Engineering scenario
A client factory selects a provider from configuration; a builder assembles options for an immutable request.

## How it works
- Configuration: choose variant
- Factory: construct implementation
- Builder: assemble options
- Product: valid object

## Common pitfalls
Constructors are sufficient for simple objects. Avoid builders that permit invalid states or factories that hide unpredictable global dependencies.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Create a builder for a request with a required customer ID.', 'Constructors are sufficient for simple objects. Avoid builders that permit invalid states or factories that hide unpredictable global dependencies.', 'public class Main {
    public static void main(String[] args) {
        var url=new StringBuilder("https://example.com").append("/orders").append("?limit=10"); System.out.println(url);
    }
}', 'https://example.com/orders?limit=10', 'Create a builder for a request with a required customer ID.', 'When is a builder useful?', 'Constructing values with several optional settings and validation','{"title": "Factory & Builder patterns", "stages": [{"label": "Configuration", "note": "choose variant"}, {"label": "Factory", "note": "construct implementation"}, {"label": "Builder", "note": "assemble options"}, {"label": "Product", "note": "valid object"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('577aaf59-9454-5882-8432-3aaa63f519ca', '0adcd1d9-ed8d-53cd-9544-aadfd1a89ec3', 1, 'When is a builder useful?', 'Always replacing every primitive', 'Constructing values with several optional settings and validation', 'Automatically creating database indexes', 'Allowing invalid required fields silently', 1, 'Factories centralize construction choices; builders make complex configuration readable and can validate invariants at construction. Constructors are sufficient for simple objects. Avoid builders that permit invalid states or factories that hide unpredictable global dependencies.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('0e974459-46b1-5cbb-b103-771d14bea36b', '0adcd1d9-ed8d-53cd-9544-aadfd1a89ec3', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'Compilation fails', 'https://example.com/orders?limit=10', 'No console output', 2, 'The example prints https://example.com/orders?limit=10. A client factory selects a provider from configuration; a builder assembles options for an immutable request.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '7deda5d9-8a9e-508a-a945-79e03b474028'::uuid,id,'adapter-decorator', 'Adapter, Decorator & proxy', 'An adapter converts an interface to one expected by a caller.', 4, 'INTERMEDIATE', 35, 'Design System', '## Core concept
An adapter converts an interface to one expected by a caller. A decorator adds behavior around a compatible interface; a proxy can control access or interception.

## Engineering scenario
Wrap a payment client with timing and retry policies; use an adapter when integrating a different SDK.

## How it works
- Caller: expected port
- Adapter: translate request
- Decorator: measure behavior
- Provider: execute operation

## Common pitfalls
Keep retry and transaction semantics explicit. Proxy-based interception may depend on method visibility and call path; self-invocation can bypass proxies.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Build a decorator that records duration around a function.', 'Keep retry and transaction semantics explicit. Proxy-based interception may depend on method visibility and call path; self-invocation can bypass proxies.', 'public class Main {
    public static void main(String[] args) {
        java.util.function.Function<String,String> base=s->s.toUpperCase(); java.util.function.Function<String,String> decorated=s->"["+base.apply(s)+"]"; System.out.println(decorated.apply("java"));
    }
}', '[JAVA]', 'Build a decorator that records duration around a function.', 'What does an adapter primarily do?', 'Translate one interface into another expected interface','{"title": "Adapter, Decorator & proxy", "stages": [{"label": "Caller", "note": "expected port"}, {"label": "Adapter", "note": "translate request"}, {"label": "Decorator", "note": "measure behavior"}, {"label": "Provider", "note": "execute operation"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('bd5cdcc8-e918-5e30-844f-62a70b22c617', '7deda5d9-8a9e-508a-a945-79e03b474028', 1, 'What does an adapter primarily do?', 'Schedule every thread', 'Store objects in a database', 'Guarantee zero latency', 'Translate one interface into another expected interface', 3, 'An adapter converts an interface to one expected by a caller. A decorator adds behavior around a compatible interface; a proxy can control access or interception. Keep retry and transaction semantics explicit. Proxy-based interception may depend on method visibility and call path; self-invocation can bypass proxies.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('2e021286-a5c3-54b4-b089-998526a921f5', '7deda5d9-8a9e-508a-a945-79e03b474028', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'No console output', 'The program throws an exception', '[JAVA]', 3, 'The example prints [JAVA]. Wrap a payment client with timing and retry policies; use an adapter when integrating a different SDK.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '8657a11a-0293-5cde-8167-ffed3d4a69d8'::uuid,id,'modular-architecture', 'Modular monolith & service boundaries', 'A modular monolith deploys as one application with explicit internal module APIs and data ownership.', 5, 'ADVANCED', 45, 'Design System', '## Core concept
A modular monolith deploys as one application with explicit internal module APIs and data ownership. Microservices add independent deployment and failure boundaries at operational cost.

## Engineering scenario
Start an academy with auth, curriculum and progress modules; split a boundary only when business and operational needs justify it.

## How it works
- Client: API
- Curriculum: owns lessons
- Progress: owns completion
- Module contract: explicit interaction

## Common pitfalls
A distributed monolith has many deployments but tight coupling. Avoid direct table access across modules and unplanned synchronous dependency chains.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Draw module ownership and allowed dependencies for the academy.', 'A distributed monolith has many deployments but tight coupling. Avoid direct table access across modules and unplanned synchronous dependency chains.', 'public class Main {
    public static void main(String[] args) {
        record LessonCompleted(String lessonId){} var event=new LessonCompleted("java"); System.out.println(event.lessonId());
    }
}', 'java', 'Draw module ownership and allowed dependencies for the academy.', 'What distinguishes a modular monolith from microservices?', 'One deployment with explicit internal module boundaries','{"title": "Modular monolith & service boundaries", "stages": [{"label": "Client", "note": "API"}, {"label": "Curriculum", "note": "owns lessons"}, {"label": "Progress", "note": "owns completion"}, {"label": "Module contract", "note": "explicit interaction"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('6891e5cb-6f8b-572c-929e-3bf03c054639', '8657a11a-0293-5cde-8167-ffed3d4a69d8', 1, 'What distinguishes a modular monolith from microservices?', 'One deployment with explicit internal module boundaries', 'Every domain must use a different database host', 'No internal interfaces', 'Always zero network calls to any dependency', 0, 'A modular monolith deploys as one application with explicit internal module APIs and data ownership. Microservices add independent deployment and failure boundaries at operational cost. A distributed monolith has many deployments but tight coupling. Avoid direct table access across modules and unplanned synchronous dependency chains.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('7f6c6566-2f5d-56b3-93a0-8ad815623dcc', '8657a11a-0293-5cde-8167-ffed3d4a69d8', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'java', 'Compilation fails', 'The program throws an exception', 'No console output', 0, 'The example prints java. Start an academy with auth, curriculum and progress modules; split a boundary only when business and operational needs justify it.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '6e561e5a-2d4e-581f-b61a-6d73fd433f54'::uuid,id,'cache-load-balance', 'Caching & load balancing', 'Load balancers distribute work across healthy instances.', 6, 'ADVANCED', 40, 'Design System', '## Core concept
Load balancers distribute work across healthy instances. Caches trade freshness and complexity for latency and reduced source load.

## Engineering scenario
A read-heavy catalog uses stateless replicas and cache-aside for popular reads; writes update or invalidate cached values.

## How it works
- Client: request
- Balancer: healthy replica
- Cache: hit/miss
- Database: authoritative lookup

## Common pitfalls
Cache invalidation, stampedes and skewed keys can cause stale or overloaded systems. Set TTL and protect source capacity; measure hit rates.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design a TTL and invalidation approach for editable lessons.', 'Cache invalidation, stampedes and skewed keys can cause stale or overloaded systems. Set TTL and protect source capacity; measure hit rates.', 'public class Main {
    public static void main(String[] args) {
        var nodes=java.util.List.of("A","B","C"); for(int i=0;i<4;i++)System.out.println(nodes.get(i%nodes.size()));
    }
}', 'A
B
C
A', 'Design a TTL and invalidation approach for editable lessons.', 'What does cache-aside normally do on a miss?', 'Load from the source and populate the cache','{"title": "Caching & load balancing", "stages": [{"label": "Client", "note": "request"}, {"label": "Balancer", "note": "healthy replica"}, {"label": "Cache", "note": "hit/miss"}, {"label": "Database", "note": "authoritative lookup"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('4f9dc770-a0ec-58e9-9b12-5f441b5d9a5a', '6e561e5a-2d4e-581f-b61a-6d73fd433f54', 1, 'What does cache-aside normally do on a miss?', 'Load from the source and populate the cache', 'Always bypass the source after expiry', 'Delete all database rows', 'Return permanent error for every miss', 0, 'Load balancers distribute work across healthy instances. Caches trade freshness and complexity for latency and reduced source load. Cache invalidation, stampedes and skewed keys can cause stale or overloaded systems. Set TTL and protect source capacity; measure hit rates.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('6130db46-a699-5cb8-b604-ac7f36958185', '6e561e5a-2d4e-581f-b61a-6d73fd433f54', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'The program throws an exception', 'A / B / C / A', 'Compilation fails', 'No console output', 1, 'The example prints A / B / C / A. A read-heavy catalog uses stateless replicas and cache-aside for popular reads; writes update or invalidate cached values.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'aa9450e6-0beb-532a-87c6-4d750e60b87c'::uuid,id,'resilience-patterns', 'Timeouts, circuit breakers & bulkheads', 'Timeouts bound waiting; circuit breakers temporarily reject calls to unhealthy dependencies; bulkheads isolate resource consumption between workloads..', 7, 'ADVANCED', 45, 'Design System', '## Core concept
Timeouts bound waiting; circuit breakers temporarily reject calls to unhealthy dependencies; bulkheads isolate resource consumption between workloads.

## Engineering scenario
Limit slow recommendation requests so they cannot exhaust resources needed for registration; use retry budgets and circuit-breaker recovery.

## How it works
- Caller: deadline
- Bulkhead: capacity limit
- Circuit breaker: allow or reject
- Dependency: success or failure

## Common pitfalls
Retry only suitable operations. Stacked retries can amplify load; tune deadlines across hops. A breaker is not a replacement for timeouts.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch a timeout/retry budget for a dependency with a 500 ms request deadline.', 'Retry only suitable operations. Stacked retries can amplify load; tune deadlines across hops. A breaker is not a replacement for timeouts.', 'public class Main {
    public static void main(String[] args) {
        int failures=4, threshold=3; System.out.println(failures>=threshold?"OPEN":"CLOSED");
    }
}', 'OPEN', 'Sketch a timeout/retry budget for a dependency with a 500 ms request deadline.', 'What is the purpose of a bulkhead?', 'Isolate resources so one workload cannot consume all capacity','{"title": "Timeouts, circuit breakers & bulkheads", "stages": [{"label": "Caller", "note": "deadline"}, {"label": "Bulkhead", "note": "capacity limit"}, {"label": "Circuit breaker", "note": "allow or reject"}, {"label": "Dependency", "note": "success or failure"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('5ce72794-4653-5294-b1da-d963623f6bd0', 'aa9450e6-0beb-532a-87c6-4d750e60b87c', 1, 'What is the purpose of a bulkhead?', 'Guarantee the dependency never fails', 'Isolate resources so one workload cannot consume all capacity', 'Encrypt all database rows automatically', 'Make every request wait forever', 1, 'Timeouts bound waiting; circuit breakers temporarily reject calls to unhealthy dependencies; bulkheads isolate resource consumption between workloads. Retry only suitable operations. Stacked retries can amplify load; tune deadlines across hops. A breaker is not a replacement for timeouts.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('31495a0c-eccb-51ca-aa6d-8116cbd637d7', 'aa9450e6-0beb-532a-87c6-4d750e60b87c', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Compilation fails', 'The program throws an exception', 'OPEN', 3, 'The example prints OPEN. Limit slow recommendation requests so they cannot exhaust resources needed for registration; use retry budgets and circuit-breaker recovery.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '391a28f0-a346-5f8f-8903-a47f8c0bb1a0'::uuid,id,'distributed-data', 'Consistency, replicas & partitioning', 'Replication copies data for availability or reads; partitioning distributes data across shards.', 8, 'ADVANCED', 45, 'Design System', '## Core concept
Replication copies data for availability or reads; partitioning distributes data across shards. Consistency describes which values readers can observe under concurrent operations.

## Engineering scenario
A read replica may lag the primary after a user updates their profile; route read-after-write traffic appropriately.

## How it works
- Write: primary
- Replication: asynchronous copy
- Read replica: possibly stale
- Client: consistency policy

## Common pitfalls
A network partition creates trade-offs between availability and strong consistency. Define business invariants before selecting a consistency model; sharding adds routing and operational complexity.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Explain a read-your-writes policy for account settings.', 'A network partition creates trade-offs between availability and strong consistency. Define business invariants before selecting a consistency model; sharding adds routing and operational complexity.', 'public class Main {
    public static void main(String[] args) {
        String primary="v2", replica="v1"; System.out.println(primary.equals(replica));
    }
}', 'false', 'Explain a read-your-writes policy for account settings.', 'What is possible with asynchronous replication?', 'A reader may temporarily observe stale data','{"title": "Consistency, replicas & partitioning", "stages": [{"label": "Write", "note": "primary"}, {"label": "Replication", "note": "asynchronous copy"}, {"label": "Read replica", "note": "possibly stale"}, {"label": "Client", "note": "consistency policy"}]}'::jsonb FROM modules WHERE slug='design-system';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('26012dbe-db49-56ca-a5a4-fab5a6e3b838', '391a28f0-a346-5f8f-8903-a47f8c0bb1a0', 1, 'What is possible with asynchronous replication?', 'A reader may temporarily observe stale data', 'Replicas automatically resolve all business conflicts', 'No write may ever succeed', 'Every replica is always synchronous', 0, 'Replication copies data for availability or reads; partitioning distributes data across shards. Consistency describes which values readers can observe under concurrent operations. A network partition creates trade-offs between availability and strong consistency. Define business invariants before selecting a consistency model; sharding adds routing and operational complexity.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('1636f504-4182-54ed-b3b7-f45c2e5b80c1', '391a28f0-a346-5f8f-8903-a47f8c0bb1a0', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'false', 'No console output', 2, 'The example prints false. A read replica may lag the primary after a user updates their profile; route read-after-write traffic appropriately.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '9ad28bf7-904b-5132-b731-1d2d11a510e7'::uuid,id,'junit-basics', 'JUnit 5 assertions & test design', 'Unit tests check a small behavior with deterministic inputs.', 2, 'BEGINNER', 30, 'Testing Observability', '## Core concept
Unit tests check a small behavior with deterministic inputs. Arrange, Act, Assert organizes each case; parameterized tests express multiple cases.

## Engineering scenario
Test a discount calculator at zero, valid and boundary amounts with explicit assertions on results.

## How it works
- Arrange: input
- Act: invoke function
- Assert: expected behavior
- Feedback: pass/fail

## Common pitfalls
Avoid tests that merely call code without meaningful assertions. Do not share mutable global fixtures; test behaviors rather than private implementation details.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Write parameterized tests for threshold and boundary values.', 'Avoid tests that merely call code without meaningful assertions. Do not share mutable global fixtures; test behaviors rather than private implementation details.', 'public class Main {
    public static void main(String[] args) {
        int result=20-5; if(result!=15)throw new AssertionError("wrong discount"); System.out.println("PASS");
    }
}', 'PASS', 'Write parameterized tests for threshold and boundary values.', 'What makes a meaningful unit test?', 'Assertions verify observable behavior','{"title": "JUnit 5 assertions & test design", "stages": [{"label": "Arrange", "note": "input"}, {"label": "Act", "note": "invoke function"}, {"label": "Assert", "note": "expected behavior"}, {"label": "Feedback", "note": "pass/fail"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('398ea192-fc09-5c84-b6a1-6bdb05ef005a', '9ad28bf7-904b-5132-b731-1d2d11a510e7', 1, 'What makes a meaningful unit test?', 'Assertions verify observable behavior', 'Never testing failure cases', 'Using a live production database', 'Only executing every method', 0, 'Unit tests check a small behavior with deterministic inputs. Arrange, Act, Assert organizes each case; parameterized tests express multiple cases. Avoid tests that merely call code without meaningful assertions. Do not share mutable global fixtures; test behaviors rather than private implementation details.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('346806e8-7352-5ab6-80b2-5fe49ec9d4e2', '9ad28bf7-904b-5132-b731-1d2d11a510e7', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'PASS', 'Compilation fails', 2, 'The example prints PASS. Test a discount calculator at zero, valid and boundary amounts with explicit assertions on results.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '917cc5ca-4f58-5f67-8068-4662ab8d16b9'::uuid,id,'mockito-doubles', 'Mockito, stubs & test doubles', 'A stub returns controlled data, a mock verifies interactions where meaningful, and a fake implements simplified behavior.', 3, 'INTERMEDIATE', 35, 'Testing Observability', '## Core concept
A stub returns controlled data, a mock verifies interactions where meaningful, and a fake implements simplified behavior. Dependency injection makes substitution straightforward.

## Engineering scenario
Test an order service by supplying a fake payment adapter; verify failed payments do not persist a confirmed order.

## How it works
- Service: behavior under test
- Double: controlled dependency
- Act: invoke service
- Assert: outcome and relevant interaction

## Common pitfalls
Over-mocking makes tests brittle and may hide broken integration contracts. Do not mock simple values or test incidental call order unless it matters.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Design a fake payment port that can simulate failure.', 'Over-mocking makes tests brittle and may hide broken integration contracts. Do not mock simple values or test incidental call order unless it matters.', 'public class Main {
    public static void main(String[] args) {
        java.util.function.Function<Integer,Boolean> fake=amount->amount>0; System.out.println(fake.apply(10));
    }
}', 'true', 'Design a fake payment port that can simulate failure.', 'What is a stub primarily used for?', 'Return controlled values to the code under test','{"title": "Mockito, stubs & test doubles", "stages": [{"label": "Service", "note": "behavior under test"}, {"label": "Double", "note": "controlled dependency"}, {"label": "Act", "note": "invoke service"}, {"label": "Assert", "note": "outcome and relevant interaction"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('b58764ae-30d5-534e-88fb-881a22ca2367', '917cc5ca-4f58-5f67-8068-4662ab8d16b9', 1, 'What is a stub primarily used for?', 'Return controlled values to the code under test', 'Automatically prove database schema correctness', 'Avoid all assertions', 'Start a production server', 0, 'A stub returns controlled data, a mock verifies interactions where meaningful, and a fake implements simplified behavior. Dependency injection makes substitution straightforward. Over-mocking makes tests brittle and may hide broken integration contracts. Do not mock simple values or test incidental call order unless it matters.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('51351562-800d-5fa4-9326-809d801e9fc9', '917cc5ca-4f58-5f67-8068-4662ab8d16b9', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'true', 'Compilation fails', 'The program throws an exception', 'No console output', 0, 'The example prints true. Test an order service by supplying a fake payment adapter; verify failed payments do not persist a confirmed order.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '218d1bc3-90c5-541a-bae2-58ae8f3802e5'::uuid,id,'integration-contract-tests', 'Integration, contract & Testcontainers', 'Integration tests check real collaborations such as SQL against PostgreSQL.', 4, 'INTERMEDIATE', 40, 'Testing Observability', '## Core concept
Integration tests check real collaborations such as SQL against PostgreSQL. Contract tests verify producer/consumer expectations. Testcontainers can provision disposable dependencies.

## Engineering scenario
Run repository tests against a disposable PostgreSQL matching production major version and apply Flyway before executing tests.

## How it works
- Test runner: provision DB
- Migrations: initialize real schema
- Application: execute integration path
- Assert: persisted contract

## Common pitfalls
In-memory databases may differ in SQL behavior. Keep test data isolated and do not point integration tests at production. A contract test does not replace all end-to-end scenarios.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Plan repository tests for unique constraints and transaction rollback.', 'In-memory databases may differ in SQL behavior. Keep test data isolated and do not point integration tests at production. A contract test does not replace all end-to-end scenarios.', 'public class Main {
    public static void main(String[] args) {
        var expected=java.util.Map.of("status","PAID"); var actual=java.util.Map.of("status","PAID"); System.out.println(expected.equals(actual));
    }
}', 'true', 'Plan repository tests for unique constraints and transaction rollback.', 'Why use a real PostgreSQL test instance?', 'Catch engine-specific query and constraint behavior','{"title": "Integration, contract & Testcontainers", "stages": [{"label": "Test runner", "note": "provision DB"}, {"label": "Migrations", "note": "initialize real schema"}, {"label": "Application", "note": "execute integration path"}, {"label": "Assert", "note": "persisted contract"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('8c81e847-c452-54d9-bd75-34404c337f08', '218d1bc3-90c5-541a-bae2-58ae8f3802e5', 1, 'Why use a real PostgreSQL test instance?', 'Guarantee every distributed component works', 'Write tests directly against production', 'Catch engine-specific query and constraint behavior', 'Avoid cleanup of test data', 2, 'Integration tests check real collaborations such as SQL against PostgreSQL. Contract tests verify producer/consumer expectations. Testcontainers can provision disposable dependencies. In-memory databases may differ in SQL behavior. Keep test data isolated and do not point integration tests at production. A contract test does not replace all end-to-end scenarios.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('297ddf81-c761-55d9-a15a-15541bf61909', '218d1bc3-90c5-541a-bae2-58ae8f3802e5', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'Compilation fails', 'true', 'The program throws an exception', 2, 'The example prints true. Run repository tests against a disposable PostgreSQL matching production major version and apply Flyway before executing tests.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'fe1560df-10c9-50a1-b521-e1d7428e09c4'::uuid,id,'http-e2e-tests', 'HTTP and browser end-to-end tests', 'End-to-end tests exercise observable flows through the system, including UI, HTTP and persistence.', 5, 'INTERMEDIATE', 40, 'Testing Observability', '## Core concept
End-to-end tests exercise observable flows through the system, including UI, HTTP and persistence. API-level tests cover contracts with less UI overhead.

## Engineering scenario
Verify registration, login, lesson completion and persisted progress using isolated test accounts; use API tests for validation edge cases.

## How it works
- Browser: user action
- HTTP: real request
- Backend: domain workflow
- Database: persisted state
- Assertion: visible outcome

## Common pitfalls
Prefer role-based locators and explicit observable conditions instead of fixed sleeps. Flakiness should be diagnosed, not hidden by endless retries.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Write an E2E scenario for bookmarking a lesson and signing back in.', 'Prefer role-based locators and explicit observable conditions instead of fixed sleeps. Flakiness should be diagnosed, not hidden by endless retries.', 'public class Main {
    public static void main(String[] args) {
        int created=201; System.out.println(created>=200&&created<300);
    }
}', 'true', 'Write an E2E scenario for bookmarking a lesson and signing back in.', 'Why prefer assertions on observable conditions to fixed sleeps?', 'Reduce timing-dependent flakiness','{"title": "HTTP and browser end-to-end tests", "stages": [{"label": "Browser", "note": "user action"}, {"label": "HTTP", "note": "real request"}, {"label": "Backend", "note": "domain workflow"}, {"label": "Database", "note": "persisted state"}, {"label": "Assertion", "note": "visible outcome"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e4494c76-fdc6-506b-b92b-4137bedb467c', 'fe1560df-10c9-50a1-b521-e1d7428e09c4', 1, 'Why prefer assertions on observable conditions to fixed sleeps?', 'Reduce timing-dependent flakiness', 'Hide all asynchronous failures', 'Guarantee infinite wait', 'Make every test dependent on internet speed', 0, 'End-to-end tests exercise observable flows through the system, including UI, HTTP and persistence. API-level tests cover contracts with less UI overhead. Prefer role-based locators and explicit observable conditions instead of fixed sleeps. Flakiness should be diagnosed, not hidden by endless retries.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('7b7619b4-e3c1-558c-b712-256581f86fe6', 'fe1560df-10c9-50a1-b521-e1d7428e09c4', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'The program throws an exception', 'No console output', 'true', 3, 'The example prints true. Verify registration, login, lesson completion and persisted progress using isolated test accounts; use API tests for validation edge cases.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT 'c39fdcde-96c8-565b-a26f-882b4e316789'::uuid,id,'structured-logging', 'Structured logs & correlation', 'Structured logging emits fields such as request ID, severity and operation, enabling filtering and correlation across services..', 6, 'INTERMEDIATE', 35, 'Testing Observability', '## Core concept
Structured logging emits fields such as request ID, severity and operation, enabling filtering and correlation across services.

## Engineering scenario
A failed checkout log includes a trace ID and error category but excludes card data and authentication tokens.

## How it works
- Request: correlation ID
- Service: structured event
- Collector: index fields
- Investigation: search by correlation

## Common pitfalls
Use levels intentionally, avoid logging secrets or unbounded user payloads, and choose retention based on operational and privacy needs.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Define a minimal log schema for lesson completion.', 'Use levels intentionally, avoid logging secrets or unbounded user payloads, and choose retention based on operational and privacy needs.', 'public class Main {
    public static void main(String[] args) {
        String requestId="req-42"; System.out.println("requestId="+requestId+" status=failed");
    }
}', 'requestId=req-42 status=failed', 'Define a minimal log schema for lesson completion.', 'What should logs omit?', 'Passwords, auth tokens and other sensitive data','{"title": "Structured logs & correlation", "stages": [{"label": "Request", "note": "correlation ID"}, {"label": "Service", "note": "structured event"}, {"label": "Collector", "note": "index fields"}, {"label": "Investigation", "note": "search by correlation"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('815cc4e8-fed9-5498-87c7-114af69e3675', 'c39fdcde-96c8-565b-a26f-882b4e316789', 1, 'What should logs omit?', 'Operation names', 'Correlation identifiers', 'Severity', 'Passwords, auth tokens and other sensitive data', 3, 'Structured logging emits fields such as request ID, severity and operation, enabling filtering and correlation across services. Use levels intentionally, avoid logging secrets or unbounded user payloads, and choose retention based on operational and privacy needs.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('c14dac3d-3c4f-54a8-af87-c3a3e286673d', 'c39fdcde-96c8-565b-a26f-882b4e316789', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'requestId=req-42 status=failed', 'Compilation fails', 'The program throws an exception', 1, 'The example prints requestId=req-42 status=failed. A failed checkout log includes a trace ID and error category but excludes card data and authentication tokens.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '6d74e178-ad1b-5798-bef8-ffcb495f186f'::uuid,id,'metrics-slos', 'Metrics, percentiles & SLOs', 'Metrics summarize system behavior as counters, gauges and histograms.', 7, 'ADVANCED', 40, 'Testing Observability', '## Core concept
Metrics summarize system behavior as counters, gauges and histograms. An SLI measures user-facing behavior; an SLO sets its target over a window.

## Engineering scenario
Track successful request ratio and latency distribution, and alert on error-budget burn rather than every isolated failure.

## How it works
- Requests: events
- Histogram: latency distribution
- SLI: success/latency rate
- SLO: target and budget

## Common pitfalls
Averages hide tails; histogram configuration affects percentile estimates. Never put user IDs into high-cardinality metric labels by default.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Propose an SLO and an alert tied to its error budget.', 'Averages hide tails; histogram configuration affects percentile estimates. Never put user IDs into high-cardinality metric labels by default.', 'public class Main {
    public static void main(String[] args) {
        int total=1000, ok=995; System.out.println(ok*100.0/total);
    }
}', '99.5', 'Propose an SLO and an alert tied to its error budget.', 'What does a latency percentile describe?', 'A value below which a given fraction of observations fall','{"title": "Metrics, percentiles & SLOs", "stages": [{"label": "Requests", "note": "events"}, {"label": "Histogram", "note": "latency distribution"}, {"label": "SLI", "note": "success/latency rate"}, {"label": "SLO", "note": "target and budget"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('e37d80c7-e8f2-55c0-80bb-02c35843be20', '6d74e178-ad1b-5798-bef8-ffcb495f186f', 1, 'What does a latency percentile describe?', 'A fixed latency guarantee for every request', 'The number of servers', 'A value below which a given fraction of observations fall', 'The average of the fastest and slowest value', 2, 'Metrics summarize system behavior as counters, gauges and histograms. An SLI measures user-facing behavior; an SLO sets its target over a window. Averages hide tails; histogram configuration affects percentile estimates. Never put user IDs into high-cardinality metric labels by default.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('06df68f7-4d47-52fb-9e58-bafe705fd9de', '6d74e178-ad1b-5798-bef8-ffcb495f186f', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'Compilation fails', 'No console output', 'The program throws an exception', '99.5', 3, 'The example prints 99.5. Track successful request ratio and latency distribution, and alert on error-budget burn rather than every isolated failure.');
INSERT INTO lessons(id,module_id,slug,title,summary,sort_order,difficulty,estimated_minutes,lesson_group,content_markdown,advanced,code_example,expected_output,practice,interview_question,interview_answer,diagram) SELECT '4e633a55-84c7-56eb-a358-6b65ec240738'::uuid,id,'tracing-profiling', 'Distributed tracing, JFR & profiling', 'A trace connects related spans across a request path.', 8, 'ADVANCED', 45, 'Testing Observability', '## Core concept
A trace connects related spans across a request path. Each span represents work with timing and context. Java Flight Recorder captures runtime events useful for CPU, allocation and lock diagnosis.

## Engineering scenario
A slow endpoint spends most time in a database span; JFR can further reveal allocation or contention within its Java process.

## How it works
- Trace: request context
- Span: API
- Child span: downstream query
- Profiler: runtime event evidence

## Common pitfalls
Sampling means not every request is traced. Correlate metrics, logs and traces; avoid putting private values in span attributes. Benchmark changes with realistic workloads.

## Try it yourself
The runnable Java example illustrates the core idea without requiring external infrastructure. Apply the engineering scenario in a configured project.

Sketch trace spans for API, DB query and response serialization.', 'Sampling means not every request is traced. Correlate metrics, logs and traces; avoid putting private values in span attributes. Benchmark changes with realistic workloads.', 'public class Main {
    public static void main(String[] args) {
        long start=10, end=35; System.out.println(end-start);
    }
}', '25', 'Sketch trace spans for API, DB query and response serialization.', 'What does a child span represent?', 'A related operation within the trace','{"title": "Distributed tracing, JFR & profiling", "stages": [{"label": "Trace", "note": "request context"}, {"label": "Span", "note": "API"}, {"label": "Child span", "note": "downstream query"}, {"label": "Profiler", "note": "runtime event evidence"}]}'::jsonb FROM modules WHERE slug='testing-observability';
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('5f7c0f0e-a831-5892-a7a2-1d6de9986203', '4e633a55-84c7-56eb-a358-6b65ec240738', 1, 'What does a child span represent?', 'A guarantee that no request was sampled out', 'An SQL table constraint', 'An unrelated deployment artifact', 'A related operation within the trace', 3, 'A trace connects related spans across a request path. Each span represents work with timing and context. Java Flight Recorder captures runtime events useful for CPU, allocation and lock diagnosis. Sampling means not every request is traced. Correlate metrics, logs and traces; avoid putting private values in span attributes. Benchmark changes with realistic workloads.');
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) VALUES ('a4548069-1bbf-59f4-ab76-fedf665f28dc', '4e633a55-84c7-56eb-a358-6b65ec240738', 2, 'Predict the console output of the Java example (line breaks shown as /).', 'No console output', 'The program throws an exception', 'Compilation fails', '25', 3, 'The example prints 25. A slow endpoint spends most time in a database span; JFR can further reveal allocation or contention within its Java process.');
ALTER TABLE lessons ALTER COLUMN diagram SET NOT NULL;
UPDATE modules SET status='PUBLISHED';
