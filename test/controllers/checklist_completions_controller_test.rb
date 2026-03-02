require "test_helper"

class ChecklistCompletionsControllerTest < ActionDispatch::IntegrationTest
  test "should get toggle" do
    get checklist_completions_toggle_url
    assert_response :success
  end
end
