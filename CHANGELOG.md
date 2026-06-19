# 2.0.3

* Fix requests silently failing on Ruby <= 2.6. `Http#url_for` returned a `URI`
  object; only typhoeus 1.6+ (resolved on Ruby 3+) coerces it to a String, so on
  the typhoeus 1.4.x line that Ruby 2.4/2.6 pull, requests never matched/routed.
  Return a String. This unblocks the gem's old consumers (garts on Ruby 2.4 /
  Rails 4.2, edoc + noobs on 2.6) during their upgrades.
* CI now covers the full consumer range — Ruby 2.4, 2.6, 2.7, 3.0, 3.4, 4.0.5 —
  by running the smoke in each Ruby's official Docker image (GitHub-hosted OS no
  longer ships 2.4–2.6). `required_ruby_version >= 2.4`.

# 2.0.2

* Ruby 4.0.5 support: `require 'json'` in the client — `JSON.parse` (in
  `response_json`) raised `uninitialized constant JSON` on a clean Ruby 4 load,
  where json is no longer auto-available.
* Add a self-contained smoke harness (`test/smoke.rb`, Typhoeus-stubbed) and a
  CI matrix over Ruby 4.0.5 / 3.4 / 3.0.

# 1.0.0

* Initial release!
