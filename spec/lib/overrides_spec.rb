# frozen_string_literal: true

require "rails_helper"

# We make sure that the checksum of the file overriden is the same
# as the expected. If this test fails, it means that the overriden
# file should be updated to match any change/bug fix introduced in the core
checksums = [
  {
    package: "decidim-core",
    files: {
      # Header language selector. This override won't be needed once updating to 0.32
      "/app/views/layouts/decidim/header/_main.html.erb" => "a090eeca739613446d2eab8f4de513b1"
    }
  }
]

describe "Overridden files", type: :view do
  checksums.each do |item|
    # rubocop:disable RSpec/LeakyLocalVariable -- the gem path is looked up once, when the file loads
    spec = Gem::Specification.find_by_name(item[:package])
    # rubocop:enable RSpec/LeakyLocalVariable

    item[:files].each do |file, signature|
      next unless spec

      it "#{spec.gem_dir}#{file} matches checksum" do
        expect(md5("#{spec.gem_dir}#{file}")).to eq(signature)
      end
    end
  end

  private

  def md5(file)
    Digest::MD5.hexdigest(File.read(file))
  end
end
