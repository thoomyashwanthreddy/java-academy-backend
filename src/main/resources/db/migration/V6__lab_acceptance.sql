ALTER TABLE labs ADD COLUMN acceptance TEXT NOT NULL DEFAULT '';
UPDATE labs SET acceptance='Migration creates employee table with required name/email and unique email; invalid rows fail
Service handles missing employee, validates updates and enforces uniqueness in the database
GET pagination is bounded; POST returns 201; update/delete and safe errors have documented status codes
Integration tests cover create, update, invalid input, conflict, missing resource and actual PostgreSQL' WHERE id='employee-api';
UPDATE labs SET acceptance='Document legal state transitions and test invalid transition rejection
Persist order update and outbox row atomically; relay marks publication after send
Consumer deduplicates event IDs with a durable unique constraint
Simulate duplicate, delayed and failed deliveries; final order state is consistent' WHERE id='order-events';
UPDATE labs SET acceptance='User email unique and session hashes stored with expiry and ownership
Use adaptive salted password hashes; no passwords or raw tokens in logs
Unauthenticated and cross-user requests rejected; server-side principal used
Test registration, login failures, expiration, revocation and throttling' WHERE id='auth-api';
UPDATE labs SET acceptance='Estimate peak reads/writes, storage growth and target latency
Compare generated IDs, collision handling and persistence constraints
Describe TTL, cache key and invalidation for edited or deleted links
Explain abuse controls, observability, fallback and recovery' WHERE id='url-shortener';
UPDATE labs SET acceptance='Specify resource/time window/ownership and conflict response
Describe a DB constraint or locking strategy for double-booking and isolation
Model payment timeout, idempotent retries and reconciliation
Define latency/error metrics, capacity assumptions and recovery process' WHERE id='booking-system';
UPDATE labs SET acceptance='Define channel consent, opt-out and notification contract
Identify durable queue, routing keys and independent workers
Describe bounded retries, dead-letter handling and idempotency keys
Define latency/error SLOs, monitoring and downstream outage strategy' WHERE id='notification-platform';
