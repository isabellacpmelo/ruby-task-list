puts "Starting database population..."

puts "Clearing existing data..."
Task.destroy_all
TaskList.destroy_all
User.destroy_all

puts "Creating users..."

usuario1 = User.create!(
  name: "João Silva",
  email: "joao@email.com"
)

usuario2 = User.create!(
  name: "Maria Santos",
  email: "maria@email.com"
)

isamelo = User.create!(
  name: "isamelo",
  email: "isamelo@dev.com"
)

puts "#{User.count} created users"

puts "Creating to-do lists..."

# João's Lists
lista_compras = usuario1.task_lists.create!(
  title: "Lista de Compras",
  description: "Compras do supermercado para a semana"
)

lista_trabalho = usuario1.task_lists.create!(
  title: "Tarefas do Trabalho",
  description: "Projetos e tarefas pendentes do trabalho"
)

lista_estudos = usuario1.task_lists.create!(
  title: "Estudos de Ruby",
  description: "Tópicos para estudar sobre Ruby on Rails"
)

# Maria's Lists
lista_casa = usuario2.task_lists.create!(
  title: "Organização da Casa",
  description: "Tarefas domésticas e organização"
)

lista_viagem = usuario2.task_lists.create!(
  title: "Planejamento de Viagem",
  description: "Preparativos para a viagem de férias"
)

# Isamelo's Lists
lista_desenvolvimento = isamelo.task_lists.create!(
  title: "Desenvolvimento",
  description: "Projetos e tarefas de desenvolvimento"
)

lista_projeto_ruby = isamelo.task_lists.create!(
  title: "Projeto Ruby Task List",
  description: "Tarefas do projeto Ruby Task List"
)

lista_estudos_avancados = isamelo.task_lists.create!(
  title: "Estudos Avançados",
  description: "Conceitos avançados de programação"
)

lista_manutencao = isamelo.task_lists.create!(
  title: "Manutenção de Sistemas",
  description: "Tarefas de manutenção e updates"
)

puts "#{TaskList.count} task lists created"

puts "Creating tasks..."

# Shopping List Tasks
lista_compras.tasks.create!([
  {
    title: "Comprar leite",
    description: "Leite integral - 2 litros",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today,
    position: 1
  },
  {
    title: "Comprar pão",
    description: "Pão francês - 10 unidades",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today,
    position: 2
  },
  {
    title: "Comprar frutas",
    description: "Maçã, banana e laranja",
    priority: Task::PRIORITIES[:low],
    due_date: Date.tomorrow,
    position: 3
  },
  {
    title: "Comprar café",
    description: "Café em pó - 500g",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today,
    position: 4,
    completed: true
  }
])

# Tasks from the Work List
lista_trabalho.tasks.create!([
  {
    title: "Revisar relatório mensal",
    description: "Revisar e enviar para o gerente",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 2,
    position: 1
  },
  {
    title: "Responder e-mails pendentes",
    description: "E-mails de clientes esperando resposta",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today,
    position: 2
  },
  {
    title: "Preparar apresentação do projeto X",
    description: "Slides e dados para a reunião de segunda-feira",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 4,
    position: 3
  },
  {
    title: "Atualizar documentação",
    description: "Atualizar docs do projeto conforme últimas mudanças",
    priority: Task::PRIORITIES[:low],
    due_date: Date.today + 7,
    position: 4
  }
])

# Tasks from the Study List
lista_estudos.tasks.create!([
  {
    title: "Estudar Rails Associations",
    description: "has_many, belongs_to, many-to-many",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 1,
    position: 1
  },
  {
    title: "Praticar Active Record Queries",
    description: "WHERE, JOIN, INCLUDES",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 3,
    position: 2
  },
  {
    title: "Aprender Action Cable",
    description: "WebSockets com Rails",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 10,
    position: 3
  },
  {
    title: "Fazer projeto pessoal em Rails",
    description: "Aplicar conceitos aprendidos",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 14,
    position: 4,
    completed: true
  }
])

# Tasks from the Household List
lista_casa.tasks.create!([
  {
    title: "Limpar a cozinha",
    description: "Limpar geladeira e organizar armários",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today,
    position: 1,
    completed: true
  },
  {
    title: "Lavar roupa",
    description: "Lavar e pendurar roupas no varal",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 1,
    position: 2
  },
  {
    title: "Organizar closet",
    description: "Tirar roupas antigas e organizar",
    priority: Task::PRIORITIES[:low],
    due_date: Date.today + 5,
    position: 3
  },
  {
    title: "Consertar a janela da sala",
    description: "A janela não abre corretamente",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 2,
    position: 4
  }
])

# Travel To-Do List Tasks
lista_viagem.tasks.create!([
  {
    title: "Tirar passaporte",
    description: "Renovar passaporte para a viagem internacional",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 30,
    position: 1
  },
  {
    title: "Comprar passagens aéreas",
    description: "Pesquisar e comprar passagens mais baratas",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 15,
    position: 2
  },
  {
    title: "Reservar hotel",
    description: "Buscar e reservar hotel no destino",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 15,
    position: 3
  },
  {
    title: "Fazer lista de mala",
    description: "Planejar o que levar",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 40,
    position: 4
  }
])

# Isamelo's Development Tasks
lista_desenvolvimento.tasks.create!([
  {
    title: "Configurar ambiente Docker",
    description: "Setup de containers para o projeto",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today,
    position: 1,
    completed: true
  },
  {
    title: "Implementar autenticação JWT",
    description: "Adicionar JWT para API",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 2,
    position: 2
  },
  {
    title: "Criar testes unitários",
    description: "Escrever testes para controllers e models",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 3,
    position: 3
  },
  {
    title: "Otimizar queries do banco",
    description: "Reduzir N+1 queries",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 5,
    position: 4
  },
  {
    title: "Documentar API",
    description: "Criar documentação Swagger",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 7,
    position: 5
  }
])

# Isamelo's Ruby Task List Project Tasks
lista_projeto_ruby.tasks.create!([
  {
    title: "Implementar filtro por data",
    description: "Adicionar filtro de tarefas por intervalo de datas",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 1,
    position: 1
  },
  {
    title: "Adicionar notificações",
    description: "Sistema de notificações para tarefas vencidas",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 4,
    position: 2
  },
  {
    title: "Melhorar responsividade",
    description: "Ajustar interface para mobile",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 6,
    position: 3
  },
  {
    title: "Implementar export para CSV",
    description: "Permitir exportação de tarefas",
    priority: Task::PRIORITIES[:low],
    due_date: Date.today + 10,
    position: 4
  },
  {
    title: "Deploy no Railway",
    description: "Configurar e fazer deploy em produção",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 8,
    position: 5
  },
  {
    title: "Adicionar dark mode completo",
    description: "Aplicar tema escuro em todas as páginas",
    priority: Task::PRIORITIES[:low],
    due_date: Date.today + 12,
    position: 6,
    completed: true
  }
])

# Isamelo's Advanced Studies
lista_estudos_avancados.tasks.create!([
  {
    title: "Estudar padrões de design",
    description: "Strategy, Observer, Factory patterns",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 2,
    position: 1
  },
  {
    title: "Aprender GraphQL",
    description: "Conceitos e implementação com Rails",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 7,
    position: 2
  },
  {
    title: "Estudar microserviços",
    description: "Arquitetura e comunicação entre serviços",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 14,
    position: 3
  },
  {
    title: "Aprender Kubernetes",
    description: "Orquestração de containers",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 21,
    position: 4
  },
  {
    title: "Estudar CI/CD",
    description: "GitHub Actions, GitLab CI",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 10,
    position: 5
  }
])

# Isamelo's System Maintenance
lista_manutencao.tasks.create!([
  {
    title: "Atualizar gems do projeto",
    description: "bundle update para versões mais recentes",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 1,
    position: 1
  },
  {
    title: "Verificar segurança",
    description: "Rodar brakeman e bundle-audit",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 2,
    position: 2
  },
  {
    title: "Limpar logs antigos",
    description: "Remover logs com mais de 30 dias",
    priority: Task::PRIORITIES[:low],
    due_date: Date.today + 15,
    position: 3
  },
  {
    title: "Fazer backup do banco",
    description: "Backup automático do PostgreSQL",
    priority: Task::PRIORITIES[:high],
    due_date: Date.today + 3,
    position: 4
  },
  {
    title: "Monitorar performance",
    description: "Analisar métricas de performance",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 5,
    position: 5
  },
  {
    title: "Atualizar dependências",
    description: "Npm, Yarn ou outras dependências",
    priority: Task::PRIORITIES[:medium],
    due_date: Date.today + 7,
    position: 6
  }
])

puts "\nDatabase population completed!"
puts "Summary:"
puts "   Users: #{User.count}"
puts "   Lists: #{TaskList.count}"
puts "   Tasks: #{Task.count}"
