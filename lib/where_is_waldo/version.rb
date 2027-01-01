# frozen_string_literal: true

module WhereIsWaldo
  # One version for the gem and the npm package, read from VERSION.
  VERSION_FILE = File.expand_path("../../VERSION", __dir__)
  # Dependabot loads the gemspec in a copy holding only the gemspec and
  # Gemfiles, so VERSION is absent there. Every real checkout and built gem has
  # it (the gemspec ships it), so the fallback never names a release.
  VERSION = File.exist?(VERSION_FILE) ? File.read(VERSION_FILE).strip : "0.0.0.dependabot"
end
