# typed: strict
# frozen_string_literal: true

require "digest"
require "rubygems/version"

tag, archive = ARGV
number = /(?:0|[1-9]\d*)/
abort "Expected a stable vMAJOR.MINOR.PATCH tag" unless /\Av#{number}\.#{number}\.#{number}\z/.match?(tag)

path = File.expand_path("../Formula/txtcv.rb", __dir__)
formula = File.read(path)
archive_url = "https://github.com/txtcv/txtcv/archive/refs/tags"

# A HEAD-only formula has no url or sha256 between homepage and head.
homepage = /^  homepage "[^"]+"\n/
url = %r{  url "#{Regexp.escape(archive_url)}/v(?<version>[\d.]+)\.tar\.gz"\n}
sha256 = /  sha256 "[0-9a-f]{64}"\n/
source = /(?<homepage>#{homepage})(?:#{url}#{sha256})?(?=  head )/

match = formula.match(source) || abort("Unrecognized formula source block")
current = match[:version]
exit if current && Gem::Version.new(current) > Gem::Version.new(tag.delete_prefix("v"))

checksum = Digest::SHA256.file(archive).hexdigest
stable = %Q(  url "#{archive_url}/#{tag}.tar.gz"\n) +
         %Q(  sha256 "#{checksum}"\n)
File.write(path, formula.sub(source) { match[:homepage] + stable })
