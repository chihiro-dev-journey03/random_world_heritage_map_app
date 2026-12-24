require "test_helper"

class WorldHeritagesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get root_url
    assert_response :success
  end

  test "should get roulette" do
    get roulette_url
    assert_response :success
  end
end
