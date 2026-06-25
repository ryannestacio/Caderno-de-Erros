# 📚 Caderno de Erros - Sistema Inteligente para Concursos

Um aplicativo Flutter completo para organizar, estudar e acompanhar seus erros em concursos públicos.

## ✨ Características Principais

### 📋 Cadastro de Questões
- **Link da questão** - Salve a fonte da questão
- **Matéria** - Ex: Direito Constitucional, Direito Administrativo
- **Assunto** - Ex: Controle de Constitucionalidade, Atos Administrativos
- **Banca** - Qual banca elaborou (CESPE, FCC, VUNESP, etc)
- **Enunciado** - Texto completo da questão
- **Gabarito** - Resposta correta
- **Explicação** - Por que você errou e o que aprendeu

### 🎯 Tipo de Erro
Categorize seus erros em:
- **Falta de Atenção** - Erros por distração
- **Conteúdo Não Visto** - Falta de conhecimento
- **Pegadinha da Banca** - Armadilhas do examinador
- **Interpretação** - Dificuldade em entender a questão

### 📊 Dashboard Inteligente
- **Gráfico de Pizza** - Distribuição de tipos de erro
- **Gráfico de Barras** - Questões por matéria
- **Estatísticas Rápidas** - Total de erros, revisadas, com dúvida, matérias
- **Histórico Visual** - Veja seus pontos fracos

### 🏷️ Painel de Matérias
- **Containers visuais** - Cada matéria em um card amarelo (cores PRF)
- **Estatísticas inline** - Total, revisadas, com dúvida
- **Acesso rápido** - Tap para ver questões da matéria

### 🔍 Filtros Avançados
- Filtrar por matéria
- Filtrar por tipo de erro
- Mostrar apenas revisadas
- Mostrar apenas com dúvida
- Combinações de filtros

### 🔄 Status de Revisão
- Marque questões como "Revisada" após estudar
- Marque "Com Dúvida" para questões que ainda precisa clarificar
- Acompanhe seu progresso

## 🎨 Design
- **Cores PRF** - Amarelo (#FDB913) e preto/cinza
- **Responsivo** - De telefones a tablets
- **Clean & Produtivo** - Foco no que importa
- **Dark elements** - Cinza elegante para contraste

## 🗂️ Estrutura do Projeto

```
lib/
├── main.dart                      # Ponto de entrada
├── models/
│   ├── error_type.dart           # Tipos de erro
│   ├── question.dart             # Modelo de questão
│   └── subject_stats.dart        # Estatísticas
├── providers/
│   └── caderno_provider.dart     # Gerenciamento de estado
├── screens/
│   ├── subjects_screen.dart      # Painel de matérias
│   ├── dashboard_screen.dart     # Dashboard
│   ├── new_question_screen.dart  # Cadastro
│   ├── questions_list_screen.dart # Listagem
│   └── question_detail_screen.dart # Detalhes
└── widgets/
    ├── subject_card.dart         # Card de matéria
    └── question_card.dart        # Card de questão
```

## 🚀 Como Usar

### Instalação
```bash
cd c:\Users\User\Programas\caderno_de_erros
flutter pub get
```

### Rodar a Aplicação
```bash
flutter run
```

Para rodar em um dispositivo específico:
```bash
# Android
flutter run -d <device_id>

# iOS
flutter run -d <device_id>

# Web
flutter run -d chrome
```

## 📱 Navegação

**Home Page (Matérias)**
- Visualize todas as matérias cadastradas
- Cada matéria mostra: Total de questões, Revisadas, Com dúvida
- Tap para ver todas as questões da matéria

**Dashboard**
- Gráficos de desempenho
- Análise visual dos tipos de erro
- Distribuição por matéria

**Botão Flutuante (+)**
- Cria nova questão
- Preenchimento de formulário completo

## 💾 Dados

### Dados Mock
O aplicativo vem com dados de exemplo para teste. Veja em `caderno_provider.dart`:
```dart
void loadMockData() {
  // Questão de exemplo
}
```

### Persistência
⚠️ **Nota**: Para persistência em banco de dados real, integre:
- SQLite (sqflite package)
- Hive (hive package)
- Firebase (firebase_core + cloud_firestore)

## 🔧 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0           # State management
  fl_chart: ^0.65.0          # Gráficos
  uuid: ^4.0.0               # IDs únicos
  intl: ^0.19.0              # Internacionalização
```

## 🎯 Fluxo de Uso

1. **Cadastrar Questão**
   - Tap no botão (+)
   - Preencha todos os campos
   - Selecione o tipo de erro
   - Salve a questão

2. **Revisar Matéria**
   - Vá para "Matérias"
   - Tap em uma matéria
   - Veja todas as questões
   - Tap em uma questão para detalhes

3. **Marcar Revisada**
   - Na questão, tap em "Revisar"
   - Status muda para verde

4. **Marcar com Dúvida**
   - Na questão, tap em "Dúvida"
   - Mostrada com ícone de interrogação

5. **Ver Dashboard**
   - Vá para "Dashboard"
   - Analise seus padrões de erro
   - Identifique pontos fracos

## 🛠️ Customização

### Mudar Cores PRF
Em `main.dart`, edite o tema:
```dart
colorScheme: const ColorScheme.light(
  primary: Color(0xFFFDB913),  // Amarelo PRF
)
```

### Adicionar Matérias
Crie um dropdown com as matérias mais comuns em `new_question_screen.dart`

### Integrar Banco de Dados
Substitua o `CadernoProvider` para usar uma solução de persistência

## ✅ Checklist de Funcionalidades

- [x] Cadastro completo de questão
- [x] Explicação do erro
- [x] Tipo de erro com 4 opções
- [x] Listagem com filtros
- [x] Status de revisão
- [x] Marcar com dúvida
- [x] Dashboard com gráficos
- [x] Painel de matérias
- [x] Cards com estatísticas
- [x] Design responsivo
- [x] Paleta PRF (amarelo + cinza)

## 📞 Suporte

Para dúvidas ou melhorias:
- Revise a estrutura do projeto
- Adicione persistência conforme necessário
- Customize cores e temas conforme desejar

## 📄 Licença

Este projeto é de código aberto para seu uso pessoal.

---

**Desenvolvido com ❤️ para ajudar no seu sucesso em concursos**
