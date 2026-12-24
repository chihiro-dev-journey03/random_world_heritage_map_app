require "test_helper"

class WorldHeritagesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get world_heritages_index_url
    assert_response :success
  end

  test "should get roulette" do
    get world_heritages_roulette_url
    assert_response :success
  end
end
