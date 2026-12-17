import pathlib,uuid,random
root=pathlib.Path(__file__).resolve().parent
ns=uuid.UUID('8294554e-0f7d-49ba-91fe-b9ff9838f43c')
def id(s):return str(uuid.uuid5(ns,s))
def q(s):return "'"+s.replace("'","''")+"'"
sql=['-- Curated additional questions and coding exercises; historical question IDs remain unchanged.']
slug=None
for line in (root/'core-quiz.txt').read_text().splitlines():
 if '|' not in line:slug=line;idx=2;continue
 idx+=1;prompt,correct,*wrong=line.split('|')
 options=[correct]+wrong;random.Random(slug+str(idx)).shuffle(options)
 args=[id('core-'+slug+str(idx)),prompt,*options,correct+'. Review the lesson and test the behavior with a small example.']
 sql.append(f"INSERT INTO questions(id,lesson_id,sort_order,prompt,option_a,option_b,option_c,option_d,correct_option,explanation) SELECT {q(args[0])}::uuid,id,{idx},"+",".join(q(x) for x in args[1:-1])+f",{options.index(correct)},{q(args[-1])} FROM lessons WHERE slug={q(slug)};")
exercises=[
('java-basics','Print a greeting','Read a whole name line; print Hello, NAME! exactly.', 'String name = scanner.nextLine(); // TODO print greeting', [('Ada','Hello, Ada!'),('Java Academy','Hello, Java Academy!'),('Yash','Hello, Yash!')]),
('java-types','Exact total cents','Read integer price cents and quantity. Print their product as a long; inputs may exceed int range when multiplied.', 'long price = scanner.nextLong(); long quantity = scanner.nextLong(); // TODO print total', [('125 3','375'),('50000 100000','5000000000'),('0 999','0')]),
('control-flow','Count even values','Read n followed by n integers. Print the number of even integers.', 'int n = scanner.nextInt(); // TODO read values and count even integers', [('5 1 2 3 4 6','3'),('3 -2 -3 0','2'),('0','0')]),
('methods','Clamp a number','Read x, low, high (low <= high). Print x clamped to the inclusive range. Implement a method.', 'int x=scanner.nextInt(), low=scanner.nextInt(), high=scanner.nextInt(); // TODO print clamp', [('9 1 5','5'),('-5 0 9','0'),('4 1 8','4')]),
('oop','Compute invoice total','Read quantity and unit cents. Use a record or class representing an invoice, then print total.', 'int qty=scanner.nextInt(), cents=scanner.nextInt(); // TODO create object and print total', [('3 50','150'),('0 300','0'),('10 999','9990')]),
('exceptions','Safe integer parsing','Read a line. Print its int value or INVALID if Integer.parseInt throws NumberFormatException.', 'String raw=scanner.nextLine(); // TODO parse and handle failure', [('42','42'),('not-a-number','INVALID'),('2147483648','INVALID')]),
('strings','Normalize title','Read a line. Print it after stripping leading/trailing whitespace and converting to uppercase with Locale.ROOT.', 'String text=scanner.nextLine(); // TODO normalize', [('  Java  ','JAVA'),(' hello world ','HELLO WORLD'),('  x ','X')]),
('collections','Distinct words','Read n then n whitespace-separated case-sensitive words. Print distinct count.', 'int n=scanner.nextInt(); // TODO use Set', [('5 a b a c b','3'),('0','0'),('3 a A a','2')]),
('generics-enums-records','Sum generic list','Read n followed by n ints; store in List<Integer> and print sum as long.', 'int n=scanner.nextInt(); // TODO use List<Integer> and sum', [('3 1 2 3','6'),('0','0'),('2 2147483647 2147483647','4294967294')]),
('spring-configuration','Validate timeout','Read integer seconds. Print VALID if between 1 and 60 inclusive, else INVALID. Java-only model of config validation.', 'int seconds=scanner.nextInt(); // TODO validate range', [('15','VALID'),('0','INVALID'),('61','INVALID')]),
('spring-validation-errors','Validate quantity','Read a quantity. Print OK for 1–100 inclusive, otherwise INVALID.', 'int quantity=scanner.nextInt(); // TODO check constraint', [('5','OK'),('-1','INVALID'),('100','OK')]),
('spring-security','Ownership check','Read owner and principal tokens. Print ALLOW if equal, DENY otherwise.', 'String owner=scanner.next(), principal=scanner.next(); // TODO authorize', [('alice bob','DENY'),('alice alice','ALLOW'),('A a','DENY')]),
('rest-pagination','Bound page size','Read requested size. Print it clamped between 1 and 100.', 'int size=scanner.nextInt(); // TODO clamp', [('25','25'),('1000','100'),('0','1')]),
('rest-idempotency','Deduplicate keys','Read n then n tokens representing request keys. Print number of unique keys (one caller).', 'int n=scanner.nextInt(); // TODO deduplicate', [('4 a a b a','2'),('0','0'),('4 a b c d','4')]),
('rest-caching','Conditional response','Read requested and current ETag. Print 304 if equal, otherwise 200.', 'String request=scanner.next(), current=scanner.next(); // TODO choose status', [('v1 v1','304'),('v1 v2','200'),('v2 v1','200')]),
('jpa-locking','Version check','Read observed and current version. Print CONFLICT if they differ, otherwise SAVE.', 'long observed=scanner.nextLong(), current=scanner.nextLong(); // TODO version check', [('2 3','CONFLICT'),('7 7','SAVE'),('5 4','CONFLICT')]),
('jpa-performance-migrations','Batch count','Read nonnegative record count and positive batch size. Print number of batches rounded up.', 'long records=scanner.nextLong(), batch=scanner.nextLong(); // TODO calculate batches', [('100 25','4'),('101 25','5'),('0 5','0')]),
]
for slug,title,prompt,starter,tests in exercises:
 eid=id('exercise-'+slug)
 source='import java.util.*;\npublic class Main {\n public static void main(String[] args) {\n  Scanner scanner=new Scanner(System.in);\n  '+starter+'\n }\n}'
 sql.append("INSERT INTO exercises(id,lesson_id,title,prompt,starter) SELECT "+q(eid)+"::uuid,id,"+','.join(q(x) for x in [title,prompt,source])+" FROM lessons WHERE slug="+q(slug)+";")
 for i,(stdin,expected) in enumerate(tests,1):sql.append("INSERT INTO exercise_tests(exercise_id,test_index,stdin,expected,visible) VALUES ("+q(eid)+f",{i},"+q(stdin)+","+q(expected)+","+('true' if i==1 else 'false')+");")
target=root.parent/'src/main/resources/db/migration/V5__practice_bank.sql'
target.write_text('\n'.join(sql)+'\n')
print('Additional questions:',sum('|' in x for x in (root/'core-quiz.txt').read_text().splitlines()), 'exercises:',len(exercises))
