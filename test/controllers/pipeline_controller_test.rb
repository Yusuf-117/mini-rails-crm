require "test_helper"

class PipelineControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pipeline_index_url
    assert_response :success
  end
end
