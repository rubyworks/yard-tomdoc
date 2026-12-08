dir = File.expand_path(File.dirname(__FILE__))
tmp = File.expand_path(dir + '/../tmp')
lib = File.expand_path(dir + '/../lib')

# This test is design to run `yard doc` on the sample project and
# check to make sure it was produced successufully.
#
describe "yard doc" do

  before do
    FileUtils.rm_rf(tmp + '/sample')
    FileUtils.mkdir(tmp) unless File.directory?(tmp)
    FileUtils.cp_r(dir + '/sample', tmp)
  end

  it "should generate documentation" do
    Dir.chdir(tmp + '/sample') do
      success = system "ruby", "-I#{lib}", "-S", "yard", "doc", "-q", "--plugin", "tomdoc", "lib/"

      assert(success, "failed to generate yard documentation")
      assert File.directory?('doc')


      html = File.read('doc/Example.html')
      html.assert.include?('Integer height of the jump')
      html.assert.include?('tartar')
    end
  end

end

