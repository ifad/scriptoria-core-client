# 2.0.2

* Ruby 4.0.5 support: `require 'json'` in the client — `JSON.parse` (in
  `response_json`) raised `uninitialized constant JSON` on a clean Ruby 4 load,
  where json is no longer auto-available.
* Add a self-contained smoke harness (`test/smoke.rb`, Typhoeus-stubbed) and a
  CI matrix over Ruby 4.0.5 / 3.4 / 3.0.

# 1.0.0

* Initial release!
