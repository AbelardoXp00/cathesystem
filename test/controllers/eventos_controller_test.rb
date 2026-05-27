require "test_helper"

class EventosControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in @user
    @future_event = eventos(:future_event)
    @past_event = eventos(:past_event)
  end

  test "should get edit for future event" do
    get edit_evento_url(@future_event)
    assert_response :success
  end

  test "should redirect edit for past event" do
    get edit_evento_url(@past_event)
    assert_redirected_to eventos_url
    assert_equal "Não é possível editar um evento que já passou.", flash[:alert]
  end

  test "should redirect update for past event" do
    patch evento_url(@past_event), params: { evento: { titulo: "New Title" } }
    assert_redirected_to eventos_url
    assert_equal "Não é possível editar um evento que já passou.", flash[:alert]
  end
end
