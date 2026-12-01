#!/bin/env ruby
#
# Usage:
#   ruby examples/calc_crammd5.rb            # prompts without echo
#   ruby examples/calc_crammd5.rb < file     # reads the first line from stdin
#
# The password is read from stdin, not from the command line, so that it does
# not appear in the process list or shell history.

require 'dovecot_crammd5'

if STDIN.tty?
  require 'io/console'
  STDERR.print 'Password: '
  secret = STDIN.noecho(&:gets)
  STDERR.print "\n"
else
  secret = STDIN.gets
end

if secret.nil?
  abort 'error: no password given'
end
secret = secret.chomp
if secret.empty?
  abort 'error: empty password'
end

str = DovecotCrammd5.calc(secret)
print "{CRAM-MD5}#{str}\n"
