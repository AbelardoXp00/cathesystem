require "test_helper"

class Admin::DashboardControllerTest < ActionDispatch::IntegrationTest
  setup do
    @coordinator = users(:one) # default admin: false
    
    # Create an admin user fixture/instance
    @admin = User.create!(
      nome: "System Admin Support",
      email: "admin_test@cathesystem.com.br",
      password: "password123",
      password_confirmation: "password123",
      admin: true
    )
  end

  test "should redirect admin panel to root for regular coordinator" do
    sign_in @coordinator
    get admin_root_url
    assert_redirected_to root_url
    assert_equal "Acesso restrito ao administrador do sistema.", flash[:alert]
  end

  test "should get admin panel index for system admin" do
    sign_in @admin
    get admin_root_url
    assert_response :success
    assert_select "h1", "Painel do Administrador"
  end

  test "should clear cache for system admin" do
    sign_in @admin
    post admin_clear_cache_url
    assert_redirected_to admin_root_url
    assert_equal "Cache do sistema limpo com sucesso!", flash[:notice]
  end

  test "should purge discarded records for system admin" do
    sign_in @admin
    post admin_purge_discarded_url
    assert_redirected_to admin_root_url
    assert_match /Limpeza de banco concluída!/, flash[:notice]
  end
end
