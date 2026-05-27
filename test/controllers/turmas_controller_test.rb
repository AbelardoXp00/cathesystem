require "test_helper"

class TurmasControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in @user
    @turma = turmas(:turma_active)
  end

  test "should create new class with room number" do
    assert_difference("Turma.count") do
      post turmas_url, params: { turma: { nome: "Nova Primeira Eucaristia", horario: "Sábado 10:00", ano_letivo: 2026, sala: "Sala 05" } }
    end

    assert_redirected_to turmas_url
    assert_equal "Sala 05", Turma.last.sala
  end

  test "should update room number of class" do
    patch turma_url(@turma), params: { turma: { sala: "Sala 10 Alterada" } }
    assert_redirected_to turmas_url
    @turma.reload
    assert_equal "Sala 10 Alterada", @turma.sala
  end
end
