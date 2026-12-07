require "test_helper"

class ApiDocsControllerTest < ActionDispatch::IntegrationTest
  test "serves the public and admin API references" do
    [ "/api-docs", "/api-docs/admin" ].each do |path|
      get path

      assert_response :success, path
    end
  end
end
