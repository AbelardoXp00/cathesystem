# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create Admin/Coordinator User (admin: false)
admin = User.find_or_initialize_by(email: "coordenacao@cathesystem.com.br")
admin.nome = "Coordenação de Catequese"
admin.password = "password123"
admin.password_confirmation = "password123"
admin.admin = false
admin.save!
puts "Created coordinator: coordenacao@cathesystem.com.br / password123"

# Create System Admin/Support User (admin: true)
sys_admin = User.find_or_initialize_by(email: "admin@cathesystem.com.br")
sys_admin.nome = "Administrador do Sistema"
sys_admin.password = "admin123"
sys_admin.password_confirmation = "admin123"
sys_admin.admin = true
sys_admin.save!
puts "Created system admin: admin@cathesystem.com.br / admin123"

# Create Catequistas
cat1 = Catequista.find_or_create_by!(
  email: "maria.souza@email.com",
  nome_completo: "Maria de Souza",
  telefone: "(11) 98888-1111",
  ativo: true
)
cat2 = Catequista.find_or_create_by!(
  email: "joao.batista@email.com",
  nome_completo: "João Batista",
  telefone: "(11) 98888-2222",
  ativo: true
)
cat3 = Catequista.find_or_create_by!(
  email: "ana.clara@email.com",
  nome_completo: "Ana Clara",
  telefone: "(11) 98888-3333",
  ativo: false
)
puts "Created Catequistas: Maria de Souza, João Batista, Ana Clara"

# Create Turmas
t1 = Turma.find_or_create_by!(
  nome: "12 anos - Primeira Eucaristia",
  horario: "Sábado 09:00",
  ano_letivo: 2026,
  catequista: cat1
)
t2 = Turma.find_or_create_by!(
  nome: "14 anos - Perseverança",
  horario: "Sábado 10:30",
  ano_letivo: 2026,
  catequista: cat2
)
t3 = Turma.find_or_create_by!(
  nome: "15 anos - Crisma",
  horario: "Sábado 14:00",
  ano_letivo: 2026,
  catequista: nil
)
puts "Created Turmas"

# Create Eventos
Evento.find_or_create_by!(
  titulo: "Retiro da Primeira Eucaristia",
  descricao: "Retiro de preparação espiritual para as crianças que receberão a Primeira Comunhão.",
  data_inicio: 2.weeks.from_now.beginning_of_day + 8.hours,
  data_fim: 2.weeks.from_now.beginning_of_day + 17.hours,
  local: "Centro Pastoral Dom Bosco"
)

Evento.find_or_create_by!(
  titulo: "Missa com Envio dos Catequizandos",
  descricao: "Missa solene onde os catequizandos serão enviados para a missão e receberão a bênção.",
  data_inicio: 3.days.from_now.beginning_of_day + 19.hours,
  data_fim: 3.days.from_now.beginning_of_day + 20.hours + 30.minutes,
  local: "Igreja Matriz de São José"
)

Evento.find_or_create_by!(
  titulo: "Formação de Catequistas",
  descricao: "Reunião de formação teológica para os catequistas da paróquia.",
  data_inicio: 1.day.ago.beginning_of_day + 14.hours,
  data_fim: 1.day.ago.beginning_of_day + 17.hours,
  local: "Salão Paroquial"
)
puts "Created Eventos (2 future, 1 past)"

# Create Catequizandos and Responsáveis
c1 = Catequizando.find_or_initialize_by(nome_completo: "Lucas Silva")
c1.data_nascimento = 12.years.ago.to_date
c1.identidade = "MG-12.345.678"
c1.cpf = "123.456.789-00"
c1.condicoes_especiais = "Autismo leve e TDAH"
c1.batismo = true
c1.eucaristia = false
c1.crisma = false
c1.save!

r1 = Responsavel.find_or_create_by!(
  nome_completo: "Carlos Silva",
  telefone: "(11) 99999-4444",
  parentesco: "Pai",
  cpf: "987.654.321-11"
)
r2 = Responsavel.find_or_create_by!(
  nome_completo: "Sandra Silva",
  telefone: "(11) 99999-5555",
  parentesco: "Mãe",
  cpf: "987.654.321-22"
)

c1.responsaveis << r1 unless c1.responsaveis.include?(r1)
c1.responsaveis << r2 unless c1.responsaveis.include?(r2)
c1.save!

Matricula.find_or_create_by!(
  catequizando: c1,
  turma: t1,
  status: "ativo"
)

c2 = Catequizando.find_or_initialize_by(nome_completo: "Mariana Santos")
c2.data_nascimento = 15.years.ago.to_date
c2.identidade = "MG-87.654.321"
c2.cpf = "321.654.987-00"
c2.condicoes_especiais = nil
c2.batismo = true
c2.eucaristia = true
c2.crisma = false
c2.save!

r3 = Responsavel.find_or_create_by!(
  nome_completo: "Eliane Santos",
  telefone: "(11) 99999-6666",
  parentesco: "Mãe",
  cpf: "456.123.789-00"
)

c2.responsaveis << r3 unless c2.responsaveis.include?(r3)
c2.save!

Matricula.find_or_create_by!(
  catequizando: c2,
  turma: t3,
  status: "ativo"
)

puts "Created Catequizandos and associated Responsáveis / Matrículas"

