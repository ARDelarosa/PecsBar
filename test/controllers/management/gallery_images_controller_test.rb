require "test_helper"

class Management::GalleryImagesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get management_gallery_images_index_url
    assert_response :success
  end

  test "should get new" do
    get management_gallery_images_new_url
    assert_response :success
  end

  test "should get create" do
    get management_gallery_images_create_url
    assert_response :success
  end

  test "should get edit" do
    get management_gallery_images_edit_url
    assert_response :success
  end

  test "should get update" do
    get management_gallery_images_update_url
    assert_response :success
  end

  test "should get destroy" do
    get management_gallery_images_destroy_url
    assert_response :success
  end
end
