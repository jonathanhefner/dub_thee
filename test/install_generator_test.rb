require "test_helper"
require "generators/dub_thee/install/install_generator"

class InstallGeneratorTest < Rails::Generators::TestCase
  tests DubThee::Generators::InstallGenerator
  destination File.expand_path("../tmp", __dir__)

  setup do
    prepare_destination
  end

  test "install generator creates page title locale file" do
    run_generator
    assert_file "config/locales/page_title.en.yml"
  end
end
