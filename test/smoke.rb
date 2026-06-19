# Load scriptoria-core-client on the upgrade target and exercise its HTTP client
# with a stubbed Typhoeus backend (no Scriptoria server). Proves the gem loads
# and runs on Ruby 4 (typhoeus 1.x / ffi resolve).
$stdout.sync = true
require 'scriptoria_core/client'
require 'typhoeus'

$failed = false
def check(label)
  yield
  puts "[ok] #{label}"
rescue => e
  puts "[FAIL] #{label}: #{e.class}: #{e.message}"
  puts e.backtrace.first(5).map { |l| "      #{l}" }
  $failed = true
end

puts "stack: ruby #{RUBY_VERSION} / typhoeus #{Typhoeus::VERSION} / " \
     "scriptoria-core-client #{ScriptoriaCore::Client::VERSION}"

Typhoeus::Config.block_connection = true   # never hit the network
ScriptoriaCore::Client.configure('http://scriptoria.test')

check "ping parses a stubbed 200 pong response" do
  Typhoeus.stub(%r{/v1/ping}).and_return(
    Typhoeus::Response.new(code: 200, body: '{"ping":"pong"}')
  )
  ScriptoriaCore::Client.ping   # raises on a bad status / body
end

check "start! returns the workflow id from a stubbed 201" do
  Typhoeus.stub(%r{/v1/workflows$}).and_return(
    Typhoeus::Response.new(code: 201, body: '{"id":"wf-42"}')
  )
  id = ScriptoriaCore::Client.start!('my_workflow', 'http://cb.test')
  raise "got #{id.inspect}" unless id == 'wf-42'
end

if $failed
  puts "\nSMOKE FAILED"
  exit 1
else
  puts "\nSMOKE OK — scriptoria-core-client loads + requests on Ruby #{RUBY_VERSION}"
end
