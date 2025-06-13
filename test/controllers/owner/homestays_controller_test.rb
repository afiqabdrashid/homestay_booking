require "test_helper"

class Owner::HomestaysControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get owner_homestays_index_url
    assert_response :success
  end

  test "should get show" do
    get owner_homestays_show_url
    assert_response :success
  end

  test "should get new" do
    get owner_homestays_new_url
    assert_response :success
  end

  test "should get create" do
    get owner_homestays_create_url
    assert_response :success
  end

  test "should get edit" do
    get owner_homestays_edit_url
    assert_response :success
  end

  test "should get update" do
    get owner_homestays_update_url
    assert_response :success
  end

  test "should get destroy" do
    get owner_homestays_destroy_url
    assert_response :success
  end
end
