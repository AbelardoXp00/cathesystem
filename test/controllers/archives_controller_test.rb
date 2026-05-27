require "test_helper"

class ArchivesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @catequizando = catequizandos(:one)
  end

  test "should redirect to login if not authenticated" do
    get archives_url
    assert_redirected_to new_user_session_url
  end

  test "should get index when authenticated" do
    sign_in @user
    get archives_url
    assert_response :success
  end

  test "should restore a discarded record" do
    sign_in @user
    # catequizandos(:one) is discarded by default in fixtures
    assert_not @catequizando.kept?

    patch restore_archive_url(@catequizando, model_type: "Catequizando")
    
    assert_redirected_to archives_url
    @catequizando.reload
    assert @catequizando.kept?
    assert_equal "Catequizando restaurado com sucesso!", flash[:notice]
  end
end
