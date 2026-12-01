# DovecotCrammd5

TODO: Write a gem description

## Installation

Add this line to your application's Gemfile:

    gem 'dovecot_crammd5'

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install dovecot_crammd5

## Test

```
$ bundle
$ rspec -fd --color

DovecotCrammd5
  pattern normal
    returns cram-md5 hash when strings passed.
    returns cram-md5 hash when string and numbers passed.
    returns cram-md5 hash when upcase and downcase strings passed.
    returns cram-md5 hash when long strings(100) passed
    returns cram-md5 hash when none alphabetical charactors
  pattern abnormal
    case none String
      raise expection when nil passed.
      raise expection when Fixnum passed.
      raise expection when Array passed.
      raise expection when Hash passed.

Finished in 0.0139 seconds
9 examples, 0 failures

```

## Usage

```ruby
require 'dovecot_crammd5'

"{CRAM-MD5}" + DovecotCrammd5.calc(password)
```

The secret is used as raw bytes, whatever its encoding is. A UTF-8 string and
the same bytes in ASCII-8BIT give the same result. Normalize the password
(e.g. Unicode NFC) in the caller if needed; this library does not.

`examples/calc_crammd5.rb` reads the password from stdin (no echo on a
terminal), so it does not appear in the process list or shell history:

    $ ruby -Ilib examples/calc_crammd5.rb
    Password:
    {CRAM-MD5}...

## Security notes

- The CRAM-MD5 value is password-equivalent. Anyone who can read it can log
  in via CRAM-MD5 without knowing the password, and can test password
  guesses at MD5 speed (no salt, no cost factor). Protect it like a
  plaintext password (access control, backups, logs).
- Prefer a salted, slow scheme (e.g. ARGON2ID, BLF-CRYPT, SHA512-CRYPT)
  with PLAIN/LOGIN over TLS when CRAM-MD5 is not required.
- Versions up to 0.0.4 computed a wrong value for multibyte (e.g. UTF-8)
  passwords: only the first N bytes were used, where N is the number of
  characters. Values generated for such passwords should be regenerated.

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create new Pull Request
