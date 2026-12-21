-- Additive lesson enrichments and knowledge checks. Existing IDs and learner records are preserved.
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
Build a duplicate-order detector using a Map keyed by order ID. A map serves lookup while a set answers membership; use LinkedHashMap if deterministic iteration is part of the output contract.

## Engineering trade-offs
Expected lookup is constant under adequate hash distribution, but collisions and resizing change observed cost. Never mutate fields used by an inserted key''s equality.

## Interview and design exercise
Compare the behavior of equal keys with different hashes and explain why the equality contract matters.
' WHERE slug='collections' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '9eeaeaa6-0080-554a-944e-b0d721f9a6d0'::uuid,l.id,200,'Which key design is safest for a hash map?','Mutable ID used in hashCode','Immutable ID with consistent equals and hashCode','Random hash each lookup','Identity-independent equals only',1,'Keys must keep their equality and hash stable while stored.' FROM lessons l WHERE l.slug='collections' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A CustomerId value object is used as the key in a cache shared by request handlers. Two separately constructed IDs representing the same customer must locate the same entry.

## Engineering trade-offs
Override equals and hashCode together. Equality should be reflexive, symmetric, transitive and consistent; mutable identity fields can invalidate lookup.

## Interview and design exercise
Construct two equal keys and explain why matching hashes alone do not prove equality.
' WHERE slug='object-contract' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '8cd429fc-994f-51fa-85f5-8e4d6c4e732e'::uuid,l.id,200,'Two objects have the same hash. What follows?','They are equal','They are the same reference','Nothing about equality necessarily','They cannot be keys',2,'Hash collisions are allowed; equals determines logical equality.' FROM lessons l WHERE l.slug='object-contract' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
An API returns an ordered list of 20,000 records and frequently indexes by offset. An array-backed list usually fits this workload better than a linked list.

## Engineering trade-offs
Insertion in the middle of ArrayList shifts elements; LinkedList must traverse unless a positioned iterator is already available. Object overhead and locality matter as well as asymptotic cost.

## Interview and design exercise
Compare repeated indexed access with a single forward traversal.
' WHERE slug='arraylist-linkedlist' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'ce7c173e-8fc8-5216-9a5d-493b2997c3c3'::uuid,l.id,200,'Which operation generally costs O(n) on LinkedList?','Reading the first item','Adding at the front','Getting an arbitrary index','Removing the first item',2,'Locating a node by index requires traversal.' FROM lessons l WHERE l.slug='arraylist-linkedlist' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
An OrderSummary is passed between threads and stored in a cache. Copy the caller''s mutable list at construction and prevent it being changed through an accessor.

## Engineering trade-offs
Final references cannot be reassigned but may still point at mutable objects; an unmodifiable view may reflect mutations of its backing list.

## Interview and design exercise
Contrast List.copyOf with storing a caller-owned mutable list; consider nested mutable elements.
' WHERE slug='immutability' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3541807c-2298-57e6-9164-db2ff96d988a'::uuid,l.id,200,'What does a final List field guarantee?','No element can change','No other thread can see it','The list is deeply immutable','The field reference cannot be reassigned',3,'Final alone does not make the referenced collection or its elements immutable.' FROM lessons l WHERE l.slug='immutability' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A utility copies numbers from a List of a subtype into a collection that can accept them. Design a signature using producer extends and consumer super.

## Engineering trade-offs
Generic types are invariant. Type erasure prevents directly instantiating a type parameter or checking an arbitrary parameterized type at runtime.

## Interview and design exercise
Give a reason List<Integer> is not a subtype of List<Number>.
' WHERE slug='generics-type-erasure' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a8270c8e-765e-5b38-a371-00180dac1db2'::uuid,l.id,200,'Which wildcard is suitable for reading Numbers from a list?','List<? extends Number>','List<? super Number>','List<Object>','List<?> with no cast',0,'An upper-bounded wildcard guarantees read values are Numbers.' FROM lessons l WHERE l.slug='generics-type-erasure' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A report filters a large collection and needs only the first qualifying item. A filter plus findFirst can avoid processing every item in a sequential pipeline.

## Engineering trade-offs
Intermediate operations are lazy; terminal operations trigger traversal. Stateful operations such as sorted may need buffering. Avoid side effects because evaluation can short-circuit.

## Interview and design exercise
Predict which records are inspected when the first match is at index two.
' WHERE slug='stream-laziness' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '00c5ba5d-888d-5b8c-ac60-c6143edc05cf'::uuid,l.id,200,'When does a stream filter normally execute?','At stream declaration','When a terminal operation consumes it','At class loading','Every time the collection changes',1,'Intermediate operations are evaluated as part of terminal traversal.' FROM lessons l WHERE l.slug='stream-laziness' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A CPU-heavy data transformation operates on independently processed items. Compare sequential and parallel execution with the same data and measure before adopting parallelism.

## Engineering trade-offs
Encounter order, splitting cost, shared state, blocking I/O and contention can erase the benefit. Reductions require an associative operation and appropriate identity.

## Interview and design exercise
Explain why adding elements to a shared ArrayList from a parallel stream is unsafe.
' WHERE slug='parallel-streams' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '148b1b29-2335-5f92-9fbc-684b44d10fc1'::uuid,l.id,200,'Which reduction property matters for parallel grouping?','Random order','Mutable global accumulator','Associativity','Network latency',2,'Associativity allows partitions to combine without changing the result.' FROM lessons l WHERE l.slug='parallel-streams' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A worker publishes a result and then marks a volatile ready flag. A reader that observes the write to the flag can observe prior actions through the happens-before relationship.

## Engineering trade-offs
Visibility is not mutual exclusion. Multiple writers and compound updates need an appropriate synchronization strategy; timing alone is not a memory-order guarantee.

## Interview and design exercise
Draw the write-result, write-flag, read-flag, read-result sequence.
' WHERE slug='jmm-happens-before' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '2792ef9d-2e82-59e8-b2d0-5172d90c0883'::uuid,l.id,200,'What provides a happens-before relation for the matching read?','A sleep call','Thread name','A write and subsequent read of the same volatile field','Repeated printing',2,'Volatile publication establishes the memory-order relation, not sleep or timing.' FROM lessons l WHERE l.slug='jmm-happens-before' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A request counter is incremented by many threads. Use an atomic increment rather than relying on volatile count++ to avoid lost updates.

## Engineering trade-offs
An increment comprises read, modify and write; volatile makes visibility guarantees but does not combine these into one atomic operation. For multiple fields, protect the invariant together.

## Interview and design exercise
Trace two threads reading count=7 before either writes.
' WHERE slug='volatile-atomic' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '02b67b72-fb85-5391-a756-2872fdacbb8b'::uuid,l.id,200,'What can prevent lost increments to one counter?','volatile int alone','A fixed delay','AtomicInteger.incrementAndGet','A larger thread stack',2,'AtomicInteger provides an atomic read-modify-write operation.' FROM lessons l WHERE l.slug='volatile-atomic' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A service receives bursts of requests but has only 20 database connections. Use a bounded work queue and explicit overload response rather than unbounded asynchronous work.

## Engineering trade-offs
Thread count, resource limits, queue length and latency targets interact. Measure saturation and decide where to reject or slow arrivals.

## Interview and design exercise
Explain how a large unbounded queue can make a healthy-looking system fail its latency objective.
' WHERE slug='pool-sizing' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd8cdaaeb-0c8e-5a97-8367-e3e6eb5053ef'::uuid,l.id,200,'Which design makes overload visible?','Unbounded queue','Bounded queue with explicit rejection policy','Unlimited retries','Ignore latency',1,'Bounded queues force an overload policy instead of hiding saturation.' FROM lessons l WHERE l.slug='pool-sizing' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A blocking HTTP aggregator can use a virtual thread per request while enforcing a semaphore for a downstream dependency that allows only 30 concurrent calls.

## Engineering trade-offs
Virtual threads reduce thread-management cost for blocking workloads. They do not increase the database capacity or CPU throughput; pinning behavior differs by JDK release.

## Interview and design exercise
Separate a concurrency limit from a thread-pool size, and measure downstream saturation.
' WHERE slug='virtual-threads' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a115e6d7-8a07-5860-b83c-11767adfc0e1'::uuid,l.id,200,'What should bound access to a scarce downstream resource?','A pool of virtual threads solely to limit access','A semaphore or other explicit concurrency control','An unlimited queue','The thread name',1,'Limit the resource directly; virtual threads are not a capacity multiplier.' FROM lessons l WHERE l.slug='virtual-threads' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A pricing service receives its repository through its constructor. In tests pass a fake repository; in production let Spring resolve the bean.

## Engineering trade-offs
Constructor injection makes required dependencies explicit. Avoid circular dependencies and injecting implementation details when an interface or narrow contract is enough.

## Interview and design exercise
Describe why constructing the repository inside the service complicates testing.
' WHERE slug='spring-di' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '91468001-bbb1-5400-9fdd-560a02f34fa8'::uuid,l.id,200,'What is a benefit of constructor injection?','Eliminates all runtime errors','Automatically creates database tables','Required dependencies are explicit','Avoids all configuration',2,'Constructor injection exposes the dependency boundary.' FROM lessons l WHERE l.slug='spring-di' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
An outer method on a service calls an annotated inner method on the same object. The normal proxy-based transaction advice is bypassed by that direct self-call.

## Engineering trade-offs
Separate transactional work into a collaborator called through the proxy, or use an intentionally chosen transaction mechanism. Proxy type and framework configuration affect interception.

## Interview and design exercise
Explain where advice executes on an external bean method call versus this.someMethod().
' WHERE slug='spring-aop-proxy' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'fc064cf6-2086-5bb0-a6e1-fc94f48b0b43'::uuid,l.id,200,'What usually bypasses proxy-based advice?','Calling through a Spring-managed proxy','A direct self-invocation','Constructor injection','An integration test',1,'The invocation remains inside the target instead of passing through the proxy.' FROM lessons l WHERE l.slug='spring-aop-proxy' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A checkout transaction reserves local inventory and writes an order in the same database. A separate audit operation may intentionally require an independent transaction.

## Engineering trade-offs
REQUIRED generally joins an existing transaction; REQUIRES_NEW suspends the outer context and uses a separate transaction. Extra connections and independent commits can surprise an overloaded service.

## Interview and design exercise
Trace the business effects when the audit transaction commits but checkout later rolls back.
' WHERE slug='transaction-propagation' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'aff1c530-624d-59e2-822e-d05fc4ec52c3'::uuid,l.id,200,'Which propagation starts an independent transaction?','SUPPORTS','REQUIRED','REQUIRES_NEW','MANDATORY',2,'REQUIRES_NEW starts an independent physical transaction.' FROM lessons l WHERE l.slug='transaction-propagation' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A service exposes a public catalog and private learner notes. Apply authentication and authorization at request boundaries and verify that a user may only access their own note IDs.

## Engineering trade-offs
Authentication identifies the caller; authorization checks the operation and target resource. Hiding a button is not a security boundary.

## Interview and design exercise
Design an integration test using two users and attempt cross-account note access.
' WHERE slug='spring-security' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'eef9055d-c9b4-57a5-a815-fd0a4c6b2e4a'::uuid,l.id,200,'Where must ownership be checked?','Only in React','On the server for resource access','Only during signup','Only in the database backup',1,'Server-side ownership prevents insecure direct object references.' FROM lessons l WHERE l.slug='spring-security' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A browser calls an API on a different origin. Configure the exact permitted frontend origin and verify the actual credential mechanism.

## Engineering trade-offs
CORS controls browser cross-origin reads; it does not authenticate requests. Cookie-based sessions need CSRF protections appropriate to their mechanism; bearer-token storage has its own XSS risks.

## Interview and design exercise
Explain why a request from curl is not blocked by browser CORS policy.
' WHERE slug='oauth-cors-csrf' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'b54c0388-f0ff-56cc-87ab-8fe5984c5d13'::uuid,l.id,200,'What is CORS primarily?','A database permission system','A server-to-server authentication scheme','A browser cross-origin access policy','A password hashing mechanism',2,'CORS is enforced by browsers, not a substitute for authentication.' FROM lessons l WHERE l.slug='oauth-cors-csrf' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A client times out after the server commits a checkout. On retry, use the same caller-scoped idempotency key and request fingerprint to locate the original outcome.

## Engineering trade-offs
Enforce uniqueness atomically in the database and decide how to handle in-progress work. Reusing a key with different parameters must not silently replay an unrelated purchase.

## Interview and design exercise
Predict the response when concurrent identical requests race before a result exists.
' WHERE slug='rest-idempotency' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '37ae057a-6301-53cd-b474-2b253d984ace'::uuid,l.id,200,'What is essential to prevent duplicate writes?','A unique key scoped to the caller with atomic storage','A random key on every retry','Retry each 400','A shorter button label',0,'Atomic uniqueness and matching request identity prevent duplicate effects.' FROM lessons l WHERE l.slug='rest-idempotency' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A feed ordered by created_at may contain ties and updates while a user navigates. Use a deterministic secondary key and cursor for stable forward pagination.

## Engineering trade-offs
Offset pagination is simple but can skip or duplicate items as rows change; cursor pagination is efficient for suitable indexed ordering but does not automatically freeze a snapshot.

## Interview and design exercise
Choose an ordering pair and a query condition for the next page.
' WHERE slug='rest-pagination' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd331aa25-e4aa-55cc-ac2a-2b57cad696f4'::uuid,l.id,200,'Why include ID in an order by timestamp?','To hide old rows','To provide a deterministic tie-breaker','To eliminate authorization','To duplicate records',1,'A unique tie-breaker distinguishes rows with equal timestamps.' FROM lessons l WHERE l.slug='rest-pagination' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A list of 25 orders displays only order ID and customer name. Select a DTO projection rather than inadvertently dereferencing 25 lazy associations.

## Engineering trade-offs
Fetch strategies depend on the endpoint. A collection fetch join can multiply rows and interact poorly with pagination; measure query counts and inspect SQL.

## Interview and design exercise
Compare the number of SQL round-trips for a simple parent query plus one lazy query per parent.
' WHERE slug='jpa-fetching-nplusone' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '4e17bd9a-f568-52f5-b3f3-0798d8fa298b'::uuid,l.id,200,'What is a direct way to avoid loading unneeded fields?','Eagerly fetch all associations','Disable the database','Use a query-specific DTO projection','Open a transaction per field',2,'A projection retrieves the required result without loading whole entities.' FROM lessons l WHERE l.slug='jpa-fetching-nplusone' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A managed entity loaded inside a transaction is modified. The persistence context tracks its change and normally flushes the relevant SQL before commit.

## Engineering trade-offs
Detached entities are not automatically tracked. A merge returns a managed copy; flush sends SQL but is not the same as commit.

## Interview and design exercise
Explain which instance is managed after merging a detached entity.
' WHERE slug='entity-states' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '3f5b79c9-5132-5c31-88f9-96584c2469e7'::uuid,l.id,200,'What is flush?','A guarantee of commit','Transferring pending changes to the database','Closing every connection','Deleting a cache',1,'Flush synchronizes changes without necessarily committing the transaction.' FROM lessons l WHERE l.slug='entity-states' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
Two users edit the same record after reading version 4. An optimistic version check lets one update advance the version and makes the stale update fail.

## Engineering trade-offs
Optimistic locking detects conflicts, but callers must choose a safe retry or surface the conflict. Pessimistic locking trades earlier exclusion for blocking and potential deadlock.

## Interview and design exercise
Define the response to a stale update without overwriting the first user''s edit.
' WHERE slug='jpa-locking' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'd6ad898b-5dc6-5a2a-99a4-9a6f8a7bcf84'::uuid,l.id,200,'Which field is commonly used for optimistic locking?','A version column','A random name','The Java package name','A timestamp printed in UI only',0,'A version check detects changes since the entity was read.' FROM lessons l WHERE l.slug='jpa-locking' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A frequent query filters orders by customer and sorts by creation time. Compare an index supporting the filter and order to a sequential scan on realistic data.

## Engineering trade-offs
Indexes use disk space and affect write cost. The planner may choose a sequential scan for a large fraction of rows; confirm with an execution plan and measured data.

## Interview and design exercise
Explain why merely adding an index may not improve a query that returns most of a table.
' WHERE slug='indexes-explain' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'ac9a6132-72da-5c2a-9902-fcc8a9d5679b'::uuid,l.id,200,'What should validate an index hypothesis?','Only its name','The number of Java classes','Query plan and representative execution measurements','A forced index for every query',2,'Planner behavior and realistic metrics reveal actual performance.' FROM lessons l WHERE l.slug='indexes-explain' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A transaction reads an account while another transaction commits a change. Database isolation determines whether a later read uses a new snapshot or the prior snapshot.

## Engineering trade-offs
MVCC reduces read/write contention, but does not eliminate all conflicts. PostgreSQL Read Committed takes a snapshot per statement; stronger isolation can require retries.

## Interview and design exercise
Describe a non-repeatable read and distinguish it from a dirty read.
' WHERE slug='mvcc' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a76384ed-2e80-51d2-b151-d65c81502133'::uuid,l.id,200,'Which anomaly is a changed value between two reads?','Dirty write','Non-repeatable read','Deadlock','Unique constraint',1,'A non-repeatable read observes a changed committed value between reads.' FROM lessons l WHERE l.slug='mvcc' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
An application must add an optional column without breaking the previous version. Apply an additive migration, deploy readers/writers that tolerate both states, then backfill and enforce constraints later.

## Engineering trade-offs
Avoid editing previously applied versioned Flyway files. Large table changes and backfills may hold locks; rehearse against a copy of production data.

## Interview and design exercise
Plan an upgrade when old and new application instances briefly coexist.
' WHERE slug='sql-migrations' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'c31aaf9d-8025-585d-a2cd-dac1096fa0ba'::uuid,l.id,200,'What is the safest normal approach to a schema change?','Edit V1 after deployment','Delete history','Create a new versioned migration','Drop and recreate learner data',2,'New migrations preserve checksums and upgrade history.' FROM lessons l WHERE l.slug='sql-migrations' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A producer keys order events by order ID so related events can land in one partition under consistent partitioning. Consumers track offsets for that partition.

## Engineering trade-offs
Kafka guarantees ordering within partitions, not globally across a topic. Retrying and processing concurrency can affect application-level effects; monitor lag by partition.

## Interview and design exercise
Explain why ordering across separate orders may not be necessary.
' WHERE slug='kafka-ordering' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'f0ad1b2f-206e-5c0f-a4b7-aeb9ebc85dd3'::uuid,l.id,200,'Where does Kafka guarantee log order?','Across every broker globally','Within a partition','Across every topic','Across arbitrary external databases',1,'The partition is the ordering unit.' FROM lessons l WHERE l.slug='kafka-ordering' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A checkout saves the order and an outbox event in one local transaction. A relay publishes later; consumers deduplicate and a saga coordinates business compensation.

## Engineering trade-offs
A relay crash after publish before marking sent creates duplicate delivery. Compensation is a domain action, not a universal rollback across databases.

## Interview and design exercise
Trace the state after successful publishing but before the relay records success.
' WHERE slug='outbox-saga' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '29e25237-580e-5560-9a92-80272c1ef20f'::uuid,l.id,200,'What handles duplicate event delivery?','Assume exactly once at the network level','Ignore message IDs','Idempotent consumer or deduplication','Delete the order unconditionally',2,'Consumers need a durable way to avoid repeated business effects.' FROM lessons l WHERE l.slug='outbox-saga' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A message handler distinguishes a temporary upstream timeout from a permanent malformed payload. Retry the temporary failure with backoff and route irrecoverable messages for investigation.

## Engineering trade-offs
Unbounded retries amplify outages; use bounded attempts, jitter and observability. Dead-letter queues require a safe review and replay procedure.

## Interview and design exercise
Explain why replaying all dead letters blindly can repeat business actions.
' WHERE slug='retry-dlq' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'a4bb22e0-7fa5-5d79-82e6-a4aacf44eea2'::uuid,l.id,200,'Which failure is generally a candidate for bounded retry?','Invalid schema forever','Unsupported operation','Known permanent validation failure','Temporary upstream timeout',3,'Transient failures may resolve, unlike permanent invalid inputs.' FROM lessons l WHERE l.slug='retry-dlq' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A request depends on a slower remote service. Set an end-to-end deadline and bounded concurrency; a circuit breaker limits repeated calls during a sustained failure.

## Engineering trade-offs
Retries consume time and can increase pressure. A fallback must preserve correct semantics; returning fabricated success is not resilience.

## Interview and design exercise
Calculate how a nested retry policy can multiply downstream requests.
' WHERE slug='resilience-patterns' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT 'fcd19dcd-8fca-5a88-998b-a5855b10660f'::uuid,l.id,200,'What is a circuit breaker designed to do?','Make every call successful','Reduce calls to a failing dependency','Replace durable storage','Guarantee zero latency',1,'It can stop repeated calls temporarily while the dependency recovers.' FROM lessons l WHERE l.slug='resilience-patterns' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A pricing unit test replaces its repository with a controlled stub and verifies the actual computed price. Use interaction verification only when that interaction is itself part of the contract.

## Engineering trade-offs
Mocks tied to internal implementation can make harmless refactors fail. Unit tests do not prove SQL behavior; use integration tests for database boundaries.

## Interview and design exercise
Compare testing output with verifying every intermediate method call.
' WHERE slug='mockito-doubles' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '7f580a17-b250-59a2-a170-cd2221755d47'::uuid,l.id,200,'Which test best verifies a SQL query?','A mock that always returns rows','A real database integration test','A mock of the controller only','A string assertion on a class name',1,'A real database checks SQL semantics, unlike a stubbed response.' FROM lessons l WHERE l.slug='mockito-doubles' ON CONFLICT(id) DO NOTHING;
UPDATE lessons SET content_markdown=content_markdown || '

## Production case study
A team tracks HTTP latency and error rates for a user-facing API. Choose a service-level indicator and an objective with an explicit time window, then measure the real workload.

## Engineering trade-offs
Mean latency can hide tail behavior; histogram-based percentiles and request counts help describe distribution. Do not combine percentiles by averaging them.

## Interview and design exercise
Explain how a small number of very slow requests can be invisible in an average.
' WHERE slug='metrics-slos' AND position('## Production case study' in content_markdown)=0;
INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT '81abeaed-e623-5c4d-9b35-917a1a67a491'::uuid,l.id,200,'Which is useful for investigating tail latency?','Only average duration','Only process uptime','p95 or p99 latency distribution','Only source line count',2,'Percentiles describe the slower portion of requests.' FROM lessons l WHERE l.slug='metrics-slos' ON CONFLICT(id) DO NOTHING;
