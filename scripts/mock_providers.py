"""Local test-only provider doubles. Never deploy or connect an application with real user code to this server."""
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json,os
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        from urllib.parse import urlparse,parse_qs
        p=urlparse(self.path)
        if p.path.startswith("/repos/") and p.path.endswith("/releases"):
            source=p.path.removeprefix("/repos/").removesuffix("/releases")
            if source==os.getenv("MOCK_DISCOVERY_FAIL_SOURCE"):
                self.send_error(503);return
            data=[{"id":42,"name":"Test release "+source,"tag_name":"test","html_url":"https://github.com/"+source+"/releases/tag/test","published_at":"2025-10-01T00:00:00Z","draft":False,"prerelease":False},
            {"id":43,"name":"Unreleased test","html_url":"https://github.com/"+source+"/releases/tag/draft","published_at":"2025-10-01T00:00:00Z","draft":True}]
        elif p.path=="/youtube/v3/search":
            assert self.headers.get("X-Goog-Api-Key")=="youtube-test-key"
            q=parse_qs(p.query);assert q["videoEmbeddable"]==["true"] and q["order"]==["relevance"]
            data={"items":[{"id":{"videoId":v}} for v in ["TESTvideo01","TESTvideo02","TESTvideo03"]]}
        elif p.path=="/youtube/v3/videos":
            assert self.headers.get("X-Goog-Api-Key")=="youtube-test-key"
            data={"items":[{"id":v,"snippet":{"title":"Test tutorial "+v,"channelTitle":"Test channel","liveBroadcastContent":"none"},"status":{"embeddable":v!="TESTvideo03","privacyStatus":"public"},"statistics":{"viewCount":str(10000 if v=="TESTvideo01" else 3000)}} for v in parse_qs(p.query)["id"][0].split(",")]}
        else:self.send_error(404);return
        encoded=json.dumps(data).encode()
        self.send_response(200);self.send_header("Content-Type","application/json");self.send_header("Content-Length",str(len(encoded)));self.end_headers();self.wfile.write(encoded)
    def do_POST(self):
        if self.headers.get("Transfer-Encoding","").lower()=="chunked":
            chunks=[]
            while True:
                size=int(self.rfile.readline().strip().split(b";")[0],16)
                if not size:
                    while self.rfile.readline().strip():pass
                    break
                chunks.append(self.rfile.read(size));self.rfile.read(2)
            raw=b"".join(chunks)
        else:raw=self.rfile.read(int(self.headers.get("Content-Length","0")))
        request=json.loads(raw)
        if self.path.startswith("/submissions?"):
            assert request["enable_network"] is False
            assert request["cpu_time_limit"]==2 and request["wall_time_limit"]==5
            assert request["memory_limit"]==256000 and request["max_file_size"]==1024
            assert request["max_processes_and_or_threads"]==64
            if "V4_DUPLICATES_FIXTURE" in request["source_code"]:
                assert request["language_id"]==62
                assert "public class Main" in request["source_code"]
                out={"101 205 101 309 205":"2","1 1 1":"1","":"0"}[request["stdin"]];status={"id":3,"description":"Accepted"}
            elif "CORRECT_TEST_FIXTURE" in request["source_code"]:
                out="Hello, "+request["stdin"]+"!\n"; status={"id":3,"description":"Accepted"}
            elif "COMPILER_ERROR_FIXTURE" in request["source_code"]:
                out="";status={"id":6,"description":"Compilation Error"}
            else:
                out="wrong\n";status={"id":3,"description":"Accepted"}
            data={"status":status,"stdout":out,"stderr":None,"compile_output":"fixture: compile failure" if status["id"]==6 else None}
        elif self.path=="/v1/chat/completions":
            assert self.headers["Authorization"] in ("Bearer test-only-key","Bearer alternate-test-key")
            msg=request["messages"]
            assert msg[0]["role"]=="system"
            if "CONTEXT_TEST" in msg[-1]["content"]:
                assert "Learner code:" in msg[-1]["content"] and "Review topics:" in msg[-1]["content"] and "Runner output:" in msg[-1]["content"]
                assert "Java basics" in msg[0]["content"]
            data={"choices":[{"message":{"content":"Alternate test provider response (not actual AI)." if self.headers["Authorization"]=="Bearer alternate-test-key" else "Test provider response (not actual AI)."}}]}
        else:
            self.send_error(404);return
        encoded=json.dumps(data).encode()
        self.send_response(200);self.send_header("Content-Type","application/json");self.send_header("Content-Length",str(len(encoded)));self.end_headers();self.wfile.write(encoded)
if __name__=="__main__":
    ThreadingHTTPServer(("127.0.0.1",int(os.environ.get("MOCK_PORT","19090"))),Handler).serve_forever()
