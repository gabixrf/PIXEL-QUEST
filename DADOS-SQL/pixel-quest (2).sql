-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 20:59
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `pixel-quest`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `aulas`
--

CREATE TABLE `aulas` (
  `id` int(10) UNSIGNED NOT NULL,
  `regiao_id` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `resumo` text DEFAULT NULL,
  `conteudo` longtext DEFAULT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL,
  `publicada` tinyint(1) DEFAULT 1,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `aulas`
--

INSERT INTO `aulas` (`id`, `regiao_id`, `titulo`, `resumo`, `conteudo`, `ordem`, `publicada`, `criado_em`) VALUES
(9, 1, 'Conhecendo o mundo da programação', 'Descubra o que é programação, como os computadores utilizam instruções para realizar tarefas e qual é o papel dos programadores na criação de soluções tecnológicas presentes no nosso cotidiano.', '# 1. A tecnologia no nosso cotidiano\r\n\r\nA tecnologia está presente em diversas atividades do nosso dia a dia. Utilizamos celulares para enviar mensagens, aplicativos para pedir alimentos, caixas eletrônicos para realizar operações bancárias e computadores para estudar e trabalhar.\r\n\r\nEsses dispositivos conseguem realizar diferentes tarefas porque possuem programas responsáveis por orientar seu funcionamento.\r\n\r\n# 2. O que é um programa?\r\n\r\nUm programa de computador é um conjunto organizado de instruções que indica ao computador quais tarefas devem ser realizadas.\r\n\r\nPor exemplo, uma calculadora digital possui instruções para receber números, realizar operações matemáticas e apresentar resultados.\r\n\r\nDa mesma forma, um aplicativo de mensagens possui instruções para enviar, receber e organizar mensagens.\r\n\r\nPortanto, os programas permitem que os computadores executem tarefas de acordo com as instruções que recebem.\r\n\r\n# 3. O que é programação?\r\n\r\nProgramação é o processo de criar e organizar instruções para que um computador realize determinadas tarefas.\r\n\r\nEssas instruções são escritas utilizando linguagens de programação, que possuem regras próprias.\r\n\r\nAntes de programar, é importante compreender o problema que precisa ser resolvido e pensar em uma maneira de encontrar a solução.\r\n\r\nPor exemplo, para criar um sistema que calcule a média de um estudante, primeiro precisamos saber quais notas serão utilizadas e como o cálculo deverá ser realizado.\r\n\r\nAssim, programar significa transformar ideias e soluções em instruções que podem ser executadas por um computador.\r\n\r\n# 4. Qual é o papel do programador?\r\n\r\nO programador, também chamado de desenvolvedor, é o profissional que cria, testa, corrige e mantém programas e sistemas.\r\n\r\nSeu trabalho não consiste apenas em escrever códigos. Ele também precisa compreender problemas, planejar soluções e verificar se tudo funciona corretamente.\r\n\r\nDe maneira geral, o desenvolvimento de um programa envolve:\r\n\r\n- Identificar o problema que precisa ser resolvido.\r\n- Planejar como a solução deverá funcionar.\r\n- Desenvolver o programa utilizando uma linguagem de programação.\r\n- Realizar testes para verificar seu funcionamento.\r\n- Corrigir erros e realizar melhorias.\r\n\r\n# 5. Onde a programação é utilizada?\r\n\r\nA programação está presente em diferentes áreas da sociedade.\r\n\r\n- **Saúde:** sistemas utilizados para organizar consultas, exames e informações de pacientes.\r\n- **Educação:** plataformas de ensino, atividades digitais e sistemas escolares.\r\n- **Transporte:** aplicativos de localização, planejamento de rotas e controle de trânsito.\r\n- **Entretenimento:** jogos eletrônicos, plataformas de vídeos e aplicativos de música.\r\n\r\nEsses exemplos mostram que a programação pode ser utilizada para resolver problemas e facilitar atividades em diferentes setores.\r\n\r\n# 6. Conhecendo algumas linguagens de programação\r\n\r\nExistem diferentes linguagens utilizadas para desenvolver programas. Cada uma possui características e aplicações próprias.\r\n\r\n- **Python:** utilizada em automação, análise de dados e inteligência artificial.\r\n- **JavaScript:** muito utilizada para desenvolver funcionalidades em páginas e aplicações web.\r\n- **PHP:** utilizada principalmente no desenvolvimento de sistemas e aplicações web.\r\n- **Java:** utilizada em sistemas empresariais e desenvolvimento de aplicativos.\r\n\r\nAo longo do PIXEL QUEST, utilizaremos principalmente Python para aprender os fundamentos da programação.\r\n\r\n# 7. Conclusão\r\n\r\nNesta aula, aprendemos que a programação está presente em muitas atividades do cotidiano e permite criar soluções utilizando computadores.\r\n\r\nTambém vimos que um programa é formado por instruções, que programar envolve planejar e organizar essas instruções e que o desenvolvedor participa de todas as etapas de criação e manutenção de um sistema.\r\n\r\n**Na próxima aula:** vamos desenvolver uma habilidade essencial para quem deseja aprender programação: o pensamento lógico.', 3, 1, '2026-11-27 17:54:45'),
(10, 1, 'Aprendendo a pensar logicamente', 'Aprenda a analisar situações, identificar problemas, organizar informações e encontrar soluções utilizando o raciocínio lógico.', '# 1. O que é pensar logicamente?\r\n\r\nPensar logicamente significa **analisar uma situação, organizar informações e utilizar o raciocínio para encontrar uma solução**.\r\n\r\nNo nosso cotidiano, usamos a lógica constantemente, mesmo sem perceber. Quando decidimos qual caminho seguir, organizamos uma tarefa ou tentamos descobrir por que algo não funcionou, estamos utilizando o raciocínio lógico.\r\n\r\n# 2. A importância da lógica na programação\r\n\r\nAntes de escrever um programa, o programador precisa entender o problema que deseja resolver.\r\n\r\nA lógica ajuda a organizar o pensamento e determinar quais passos devem ser realizados para alcançar um resultado.\r\n\r\nImagine que você precisa preparar um sanduíche. Não basta separar os ingredientes: é necessário organizar as etapas para que o resultado seja alcançado.\r\n\r\nNa programação acontece algo parecido: o computador precisa receber instruções organizadas.\r\n\r\n# 3. Como desenvolver o raciocínio lógico?\r\n\r\nPodemos desenvolver a lógica por meio de atividades que exigem observação, análise e resolução de problemas.\r\n\r\nAlgumas estratégias são:\r\n\r\n- **Observar:** identificar as informações disponíveis.\r\n- **Comparar:** perceber semelhanças e diferenças.\r\n- **Organizar:** colocar informações em uma ordem coerente.\r\n- **Identificar padrões:** encontrar repetições ou sequências.\r\n- **Resolver:** utilizar as informações para encontrar uma solução.\r\n\r\n# 4. Identificando padrões\r\n\r\nUm padrão é algo que segue uma determinada regra ou organização.\r\n\r\nObserve a sequência:\r\n\r\n2, 4, 6, 8, 10...\r\n\r\nOs números aumentam de 2 em 2. Portanto, o próximo número é 12.\r\n\r\nIdentificar padrões é importante porque permite reconhecer regras e prever o que acontecerá em seguida.\r\n\r\n# 5. Resolvendo problemas passo a passo\r\n\r\nPara resolver um problema utilizando a lógica, podemos seguir três etapas:\r\n\r\n1. **Entender o problema:** descobrir o que precisa ser resolvido.\r\n2. **Planejar a solução:** organizar as ações necessárias.\r\n3. **Verificar o resultado:** analisar se a solução funcionou.\r\n\r\nEssa organização evita decisões precipitadas e ajuda a encontrar soluções mais eficientes.\r\n\r\n# 6. Conclusão\r\n\r\nO raciocínio lógico é uma das principais habilidades para quem deseja aprender programação.\r\n\r\nAntes de aprender uma linguagem de programação, é importante desenvolver a capacidade de analisar problemas, identificar padrões e organizar soluções.\r\n\r\n**Programar começa muito antes de escrever códigos: começa com o pensamento lógico.**', 4, 1, '2026-11-27 19:33:29'),
(11, 1, 'O que são algoritmos?', 'Descubra o que são algoritmos, como funcionam as sequências de instruções e por que organizar etapas é essencial para resolver problemas e desenvolver programas.', '# 1. O que é um algoritmo?\r\n\r\nUm **algoritmo** é uma sequência organizada de instruções que deve ser seguida para realizar uma tarefa ou resolver um problema.\r\n\r\nUtilizamos algoritmos em diversas situações do cotidiano, mesmo sem perceber. Seguir uma receita, montar um móvel ou organizar os passos para chegar a um destino são exemplos de atividades que envolvem instruções organizadas.\r\n\r\nNa programação, os algoritmos são utilizados para orientar o computador sobre o que ele deve fazer.\r\n\r\n# 2. Algoritmos no cotidiano\r\n\r\nImagine que você deseja preparar um copo de suco.\r\n\r\nPara realizar essa tarefa, podemos organizar as seguintes instruções:\r\n\r\n1. Pegar um copo.\r\n2. Separar o suco e a água.\r\n3. Colocar o suco no copo.\r\n4. Adicionar água.\r\n5. Misturar os ingredientes.\r\n6. Servir.\r\n\r\nEssa sequência representa um algoritmo, pois apresenta instruções organizadas para alcançar um resultado.\r\n\r\n# 3. Características de um algoritmo\r\n\r\nUm bom algoritmo precisa apresentar algumas características importantes:\r\n\r\n- **Clareza:** as instruções devem ser fáceis de compreender.\r\n- **Organização:** os passos devem seguir uma ordem coerente.\r\n- **Precisão:** cada instrução deve indicar claramente o que precisa ser feito.\r\n- **Finalização:** o algoritmo deve possuir um objetivo e terminar após realizar as etapas necessárias.\r\n\r\nQuando uma instrução não é clara ou está fora de ordem, a execução pode apresentar problemas.\r\n\r\n# 4. A ordem das instruções importa?\r\n\r\nSim! A ordem das instruções é fundamental para que um algoritmo funcione corretamente.\r\n\r\nImagine o seguinte exemplo:\r\n\r\n1. Colocar a pasta na escova.\r\n2. Escovar os dentes.\r\n3. Pegar a escova.\r\n\r\nEssa sequência apresenta um problema: a pessoa tenta utilizar a escova antes de pegá-la.\r\n\r\nUma sequência melhor organizada seria:\r\n\r\n1. Pegar a escova.\r\n2. Colocar a pasta na escova.\r\n3. Escovar os dentes.\r\n\r\nPerceba que as mesmas ações podem produzir resultados diferentes dependendo da ordem em que são executadas.\r\n\r\n# 5. Algoritmos na programação\r\n\r\nNa programação, um algoritmo representa o planejamento da solução de um problema.\r\n\r\nAntes de escrever um programa, o desenvolvedor precisa pensar nas instruções necessárias e na ordem em que elas devem acontecer.\r\n\r\nPor exemplo, um sistema que calcula a soma de dois números precisa seguir uma sequência:\r\n\r\n1. Receber o primeiro número.\r\n2. Receber o segundo número.\r\n3. Somar os dois valores.\r\n4. Apresentar o resultado.\r\n\r\nPosteriormente, essas instruções poderão ser transformadas em código utilizando uma linguagem de programação.\r\n\r\n# 6. Conclusão\r\n\r\nAlgoritmos são fundamentais para a programação porque permitem organizar instruções e definir como um problema será resolvido.\r\n\r\nAprender a construir algoritmos é um passo importante para desenvolver programas, pois **todo programa começa com uma sequência de instruções planejadas**.', 5, 1, '2026-11-27 19:43:59'),
(12, 1, 'Organizando sequências de instruções', 'Aprenda a organizar instruções em uma sequência lógica, compreendendo como a ordem das ações influencia a execução de tarefas e a resolução de problemas.', '# 1. Por que organizar instruções?\r\n\r\nNa programação, não basta saber quais ações precisam ser realizadas. Também é necessário determinar **em qual ordem elas devem acontecer**.\r\n\r\nUma sequência de instruções é um conjunto de passos organizados para alcançar um objetivo.\r\n\r\nImagine que você precisa preparar seu material para estudar. Não seria muito eficiente começar a escrever antes de pegar o caderno e a caneta.\r\n\r\nPor isso, organizar as ações é fundamental para evitar erros e alcançar o resultado esperado.\r\n\r\n# 2. Entendendo a sequência lógica\r\n\r\nUma sequência lógica apresenta instruções em uma ordem coerente, na qual cada etapa contribui para a realização da próxima.\r\n\r\nObserve o exemplo de como preparar um computador para uso:\r\n\r\n1. Verificar se o computador está conectado à energia.\r\n2. Pressionar o botão de ligar.\r\n3. Aguardar o sistema iniciar.\r\n4. Fazer login, caso seja solicitado.\r\n5. Começar a utilizar o computador.\r\n\r\nCada instrução possui uma posição adequada. Alterar essa ordem pode dificultar ou impedir a realização da tarefa.\r\n\r\n# 3. O que acontece quando a ordem está errada?\r\n\r\nQuando as instruções são organizadas incorretamente, o resultado pode não ser o esperado.\r\n\r\nObserve esta sequência:\r\n\r\n1. Colocar o alimento no prato.\r\n2. Ligar o fogão.\r\n3. Preparar o alimento.\r\n\r\nExiste um problema: o alimento foi colocado no prato antes mesmo de ser preparado.\r\n\r\nUma sequência mais adequada seria:\r\n\r\n1. Ligar o fogão.\r\n2. Preparar o alimento.\r\n3. Colocar o alimento no prato.\r\n\r\nEsse exemplo mostra que a organização das instruções influencia diretamente o resultado.\r\n\r\n# 4. Sequências e dependência entre ações\r\n\r\nAlgumas instruções dependem da conclusão de outras para serem realizadas.\r\n\r\nPor exemplo, para enviar uma mensagem pelo computador, normalmente precisamos:\r\n\r\n1. Abrir o aplicativo de mensagens.\r\n2. Escolher o destinatário.\r\n3. Escrever a mensagem.\r\n4. Enviar a mensagem.\r\n\r\nNão faz sentido enviar uma mensagem antes de escrevê-la ou escolher para quem ela será enviada.\r\n\r\nEssa relação entre as etapas é importante para construir algoritmos corretos.\r\n\r\n# 5. Sequências na programação\r\n\r\nNa programação, uma sequência representa a execução de instruções na ordem em que foram organizadas.\r\n\r\nImagine um programa que precisa calcular a soma de dois números.\r\n\r\nO planejamento pode ser organizado assim:\r\n\r\n1. Obter o primeiro número.\r\n2. Obter o segundo número.\r\n3. Realizar a soma.\r\n4. Mostrar o resultado.\r\n\r\nO computador executará as instruções conforme a lógica definida pelo programador.\r\n\r\nPosteriormente, aprenderemos a transformar essas sequências em comandos utilizando uma linguagem de programação.\r\n\r\n# 6. Conclusão\r\n\r\nOrganizar sequências de instruções é essencial para construir algoritmos e desenvolver programas.\r\n\r\nUma boa sequência precisa apresentar passos claros, organizados e em uma ordem que permita alcançar o objetivo.\r\n\r\n**Na programação, a ordem das instruções faz parte da solução do problema.**', 6, 1, '2026-11-27 19:46:03'),
(13, 1, 'Identificando e corrigindo erros em algoritmos', 'Aprenda a identificar erros em sequências de instruções, compreender suas causas e corrigir algoritmos para que eles alcancem o resultado esperado.', '# 1. O que são erros em algoritmos?\r\n\r\nUm algoritmo é uma sequência de instruções criada para resolver um problema ou realizar uma tarefa. Porém, nem sempre essas instruções estão corretas.\r\n\r\nUm erro acontece quando alguma etapa apresenta um problema que impede o algoritmo de alcançar o resultado esperado.\r\n\r\nNa programação, identificar e corrigir erros é uma atividade muito importante, pois até mesmo uma pequena falha pode comprometer o funcionamento de um programa.\r\n\r\n# 2. Por que os erros acontecem?\r\n\r\nOs erros em algoritmos podem acontecer por diferentes motivos:\r\n\r\n- **Ordem incorreta:** as instruções estão organizadas em uma sequência inadequada.\r\n- **Instruções incompletas:** falta uma etapa necessária para realizar a tarefa.\r\n- **Instruções pouco claras:** não é possível entender exatamente o que deve ser feito.\r\n- **Ações desnecessárias:** existem etapas que não contribuem para alcançar o objetivo.\r\n\r\nIdentificar a causa do problema é o primeiro passo para encontrar uma solução.\r\n\r\n# 3. Identificando um erro em uma sequência\r\n\r\nImagine que uma pessoa deseja escovar os dentes, mas organiza as instruções desta maneira:\r\n\r\n1. Colocar pasta na escova.\r\n2. Escovar os dentes.\r\n3. Pegar a escova.\r\n\r\nExiste um erro nessa sequência: a pessoa tenta utilizar a escova antes de pegá-la.\r\n\r\nPara corrigir o algoritmo, basta reorganizar as instruções:\r\n\r\n1. Pegar a escova.\r\n2. Colocar pasta na escova.\r\n3. Escovar os dentes.\r\n\r\nObserve que não foi necessário criar novas ações. O problema estava na ordem das instruções.\r\n\r\n# 4. Como corrigir erros em algoritmos?\r\n\r\nPara corrigir um algoritmo, podemos seguir algumas etapas:\r\n\r\n1. **Analisar:** observar todas as instruções.\r\n2. **Identificar:** encontrar a etapa que apresenta o problema.\r\n3. **Corrigir:** modificar, adicionar ou reorganizar as instruções necessárias.\r\n4. **Verificar:** analisar se o algoritmo corrigido alcança o resultado esperado.\r\n\r\nEsse processo ajuda a desenvolver o pensamento crítico e a capacidade de resolver problemas.\r\n\r\n# 5. A importância dos testes\r\n\r\nDepois de corrigir um algoritmo, é importante verificar se ele realmente funciona.\r\n\r\nPara isso, podemos simular a execução das instruções, acompanhando cada etapa e observando o resultado.\r\n\r\nImagine que um algoritmo foi criado para preparar um copo de suco. Ao seguir as instruções, percebemos que a água não foi adicionada.\r\n\r\nMesmo que as outras etapas estejam corretas, o resultado não será o esperado.\r\n\r\nAo identificar essa falha, podemos adicionar a instrução que estava faltando e testar novamente.\r\n\r\n# 6. Erros fazem parte do aprendizado\r\n\r\nNa programação, cometer erros não significa que o trabalho foi perdido.\r\n\r\nOs programadores analisam, testam e corrigem seus algoritmos constantemente. Esse processo faz parte do desenvolvimento de soluções.\r\n\r\n**Um bom programador não é aquele que nunca erra, mas aquele que consegue identificar problemas e encontrar maneiras de resolvê-los.**\r\n\r\n# 7. Conclusão\r\n\r\nIdentificar e corrigir erros é uma habilidade essencial para desenvolver algoritmos e programas.\r\n\r\nAo analisar instruções, encontrar falhas, realizar correções e verificar os resultados, conseguimos criar soluções mais organizadas e eficientes.', 7, 1, '2026-11-27 19:48:19'),
(14, 1, 'Conhecendo as linguagens de programação e o Python', 'Conheça as linguagens de programação, entenda como elas permitem criar instruções para computadores e descubra as principais características da linguagem Python.', '# 1. O que são linguagens de programação?\r\n\r\nUma linguagem de programação é uma forma de escrever instruções que podem ser interpretadas e executadas por um computador.\r\n\r\nAssim como as pessoas utilizam idiomas para se comunicar, os programadores utilizam linguagens de programação para criar programas, aplicativos, jogos e sistemas.\r\n\r\nCada linguagem possui suas próprias regras, palavras-chave e formas de organizar instruções.\r\n\r\n# 2. Para que servem as linguagens de programação?\r\n\r\nAs linguagens de programação permitem transformar ideias e soluções em programas que podem ser executados por computadores.\r\n\r\nElas são utilizadas em diversas áreas, como:\r\n\r\n- **Desenvolvimento de sites:** criação de páginas e sistemas acessados pela internet.\r\n- **Desenvolvimento de jogos:** criação de personagens, cenários e mecânicas.\r\n- **Aplicativos:** desenvolvimento de ferramentas para celulares e computadores.\r\n- **Automação:** realização automática de tarefas.\r\n- **Inteligência artificial:** desenvolvimento de sistemas capazes de analisar informações e realizar tarefas inteligentes.\r\n\r\n# 3. Conhecendo algumas linguagens\r\n\r\nExistem diversas linguagens de programação, cada uma com características e aplicações diferentes.\r\n\r\n**Python:** conhecida por sua sintaxe simples e legível. É utilizada em automação, análise de dados, inteligência artificial e desenvolvimento de aplicações.\r\n\r\n**JavaScript:** muito utilizada no desenvolvimento de páginas e aplicações interativas para a internet.\r\n\r\n**PHP:** utilizada principalmente no desenvolvimento de sistemas e aplicações que funcionam em servidores, como sites com cadastro e banco de dados.\r\n\r\n**Java:** utilizada em sistemas corporativos, aplicações e diversos outros tipos de software.\r\n\r\nEssas são apenas algumas das muitas linguagens existentes.\r\n\r\n# 4. O que é Python?\r\n\r\nPython é uma linguagem de programação criada por Guido van Rossum e lançada em 1991.\r\n\r\nUma de suas principais características é a facilidade de leitura. Seus comandos possuem uma estrutura que permite compreender o que está acontecendo mesmo nos primeiros contatos com a programação.\r\n\r\nPor isso, Python é bastante utilizada por iniciantes e também por profissionais experientes.\r\n\r\n# 5. Por que vamos aprender Python no PIXEL QUEST?\r\n\r\nEscolhemos Python porque ela permite aprender programação de maneira gradual, começando com conceitos básicos e avançando para atividades mais complexas.\r\n\r\nCom ela, poderemos desenvolver programas que realizam cálculos, recebem informações, apresentam resultados e resolvem problemas.\r\n\r\nDurante o PIXEL QUEST, você aprenderá a escrever, executar e corrigir códigos Python diretamente no editor da plataforma.\r\n\r\n# 6. Como um computador executa um programa?\r\n\r\nO computador não interpreta diretamente todas as instruções escritas em uma linguagem de programação da mesma maneira que uma pessoa.\r\n\r\nPara executar um programa, são utilizados mecanismos que traduzem ou interpretam as instruções para que o computador consiga realizá-las.\r\n\r\nNo caso do Python, utilizamos um interpretador, que permite executar o código e apresentar os resultados.\r\n\r\n# 7. Conclusão\r\n\r\nAs linguagens de programação são ferramentas utilizadas para transformar ideias em soluções tecnológicas.\r\n\r\nPython será nossa primeira linguagem de programação no PIXEL QUEST. A partir das próximas aulas, começaremos a conhecer o ambiente de programação e a escrever nossos primeiros comandos.\r\n\r\n**Agora você já conhece a linguagem que utilizará em sua jornada como programador!**', 8, 1, '2026-11-27 19:51:13'),
(15, 1, 'Conhecendo o editor e executando o primeiro programa', 'Conheça o ambiente de programação do PIXEL QUEST, descubra como escrever e executar códigos Python e desenvolva seu primeiro programa.', '# 1. Conhecendo o ambiente de programação\r\n\r\nAgora que você já conhece os conceitos básicos da programação e sabe o que é Python, chegou a hora de começar a escrever seus próprios códigos!\r\n\r\nPara isso, utilizaremos o editor de programação integrado ao PIXEL QUEST.\r\n\r\nUm editor de código é uma ferramenta que permite escrever, visualizar e organizar instruções de uma linguagem de programação.\r\n\r\nNo nosso ambiente, você encontrará:\r\n\r\n- **Editor de código:** espaço onde você escreve suas instruções Python.\r\n- **Botão executar:** inicia a execução do código escrito.\r\n- **Área de saída:** apresenta os resultados produzidos pelo programa.\r\n- **Mensagens de erro:** ajudam a identificar problemas que podem impedir a execução.\r\n\r\nCada uma dessas partes possui uma função importante durante o desenvolvimento de um programa.\r\n\r\n# 2. Escrevendo seu primeiro código\r\n\r\nEm Python, podemos utilizar a função `print()` para apresentar informações na tela.\r\n\r\nObserve o exemplo:\r\n\r\n```python\r\nprint(\"Olá, mundo!\")\r\n```\r\n\r\nEsse pequeno programa possui uma instrução que solicita ao computador a exibição da mensagem:\r\n\r\nOlá, mundo!\r\n\r\nA função `print()` será estudada com mais detalhes na próxima aula. Por enquanto, é importante entender como escrever e executar um comando.\r\n\r\n# 3. Como executar um programa?\r\n\r\nPara executar seu primeiro código no PIXEL QUEST, siga estas etapas:\r\n\r\n1. Acesse o editor de Python.\r\n2. Digite o código apresentado anteriormente.\r\n3. Clique no botão de executar.\r\n4. Aguarde o processamento.\r\n5. Observe o resultado na área de saída.\r\n\r\nSe tudo estiver correto, você verá a mensagem `Olá, mundo!`.\r\n\r\nParabéns! Você acabou de executar seu primeiro programa em Python.\r\n\r\n# 4. Entendendo os erros\r\n\r\nDurante a programação, é comum escrever alguma instrução incorretamente.\r\n\r\nPor exemplo:\r\n\r\n```python\r\nprint(\"Olá, mundo!\"\r\n```\r\n\r\nNesse exemplo, falta um parêntese de fechamento. Por isso, o Python não consegue interpretar corretamente a instrução.\r\n\r\nQuando isso acontece, o programa apresenta uma mensagem de erro.\r\n\r\nÉ importante aprender a observar essas mensagens, pois elas ajudam a descobrir onde está o problema.\r\n\r\n# 5. A importância de testar o código\r\n\r\nEscrever um programa não significa que ele funcionará corretamente na primeira tentativa.\r\n\r\nPor isso, os programadores executam seus códigos, observam os resultados e fazem alterações quando necessário.\r\n\r\nEsse processo permite identificar problemas e verificar se as instruções estão produzindo o resultado esperado.\r\n\r\n# 6. Conclusão\r\n\r\nNesta aula, você conheceu o editor do PIXEL QUEST, aprendeu a escrever uma instrução Python e executou seu primeiro programa.\r\n\r\nA partir de agora, você começará a aprender os comandos utilizados para desenvolver programas cada vez mais completos.\r\n\r\n**Sua jornada como programador começou!**', 9, 1, '2026-11-27 19:54:30'),
(16, 1, 'Exibindo informações com print()', 'Aprenda a utilizar a função print() em Python para exibir textos, números e resultados na tela, explorando diferentes maneiras de apresentar informações.', '# 1. Relembrando o comando print()\r\n\r\nNa aula anterior, você executou seu primeiro programa utilizando a função `print()`.\r\n\r\nEm Python, o `print()` é utilizado para **exibir informações na tela**, permitindo que o programa apresente mensagens, números e resultados.\r\n\r\nObserve:\r\n\r\n```python\r\nprint(\"Olá, mundo!\")\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nOlá, mundo!\r\n```\r\n\r\nTudo o que colocamos dentro dos parênteses será utilizado pelo comando para apresentar uma informação.\r\n\r\n# 2. Exibindo textos\r\n\r\nPara exibir uma mensagem escrita, utilizamos aspas simples ou duplas dentro do `print()`.\r\n\r\nExemplos:\r\n\r\n```python\r\nprint(\"Estou aprendendo Python!\")\r\nprint(\'Meu primeiro programa\')\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nEstou aprendendo Python!\r\nMeu primeiro programa\r\n```\r\n\r\nAs aspas indicam que aquele conteúdo é um texto. Em programação, esse tipo de informação é chamado de string.\r\n\r\n# 3. Exibindo números\r\n\r\nO `print()` também consegue apresentar números diretamente, sem a necessidade de utilizar aspas.\r\n\r\nExemplo:\r\n\r\n```python\r\nprint(10)\r\nprint(25)\r\nprint(3.5)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n10\r\n25\r\n3.5\r\n```\r\n\r\nPerceba que os números foram apresentados sem aspas. Isso acontece porque eles são valores numéricos, e não textos.\r\n\r\n# 4. Exibindo diferentes informações\r\n\r\nTambém podemos utilizar vários comandos `print()` para apresentar diferentes informações em sequência.\r\n\r\nExemplo:\r\n\r\n```python\r\nprint(\"Nome: Ana\")\r\nprint(\"Idade:\")\r\nprint(18)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nNome: Ana\r\nIdade:\r\n18\r\n```\r\n\r\nPor padrão, cada chamada de `print()` termina com uma quebra de linha. Por isso, as informações aparecem em linhas diferentes.\r\n\r\n# 5. Exibindo textos e números juntos\r\n\r\nPodemos utilizar diferentes comandos `print()` para apresentar textos e números em um mesmo programa.\r\n\r\nExemplo:\r\n\r\n```python\r\nprint(\"Minha idade é:\")\r\nprint(20)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nMinha idade é:\r\n20\r\n```\r\n\r\nObserve que cada informação foi exibida separadamente. Mais adiante, aprenderemos outras maneiras de combinar textos e valores em uma mesma mensagem.\r\n\r\n# 6. Cuidados ao utilizar print()\r\n\r\nAlguns detalhes são importantes para evitar erros:\r\n\r\n- Textos precisam estar entre aspas.\r\n- Números podem ser apresentados sem aspas.\r\n- Os parênteses precisam estar corretamente fechados.\r\n- As aspas utilizadas para abrir um texto precisam ser fechadas.\r\n\r\nObserve um exemplo incorreto:\r\n\r\n```python\r\nprint(\"Olá, mundo!)\r\n```\r\n\r\nNesse caso, falta fechar as aspas. Por isso, o Python não consegue interpretar corretamente a instrução.\r\n\r\n# 7. Conclusão\r\n\r\nA função `print()` é um dos comandos mais utilizados em Python, pois permite apresentar informações e resultados ao usuário.\r\n\r\nAgora você já sabe exibir textos, números e diferentes mensagens utilizando esse comando.\r\n\r\n**Aprender a apresentar informações é um dos primeiros passos para construir programas interativos.**', 10, 1, '2026-11-27 20:00:08'),
(17, 1, 'Conhecendo as variáveis', 'Descubra o que são variáveis, como elas armazenam informações na memória do programa e por que são fundamentais para criar códigos capazes de trabalhar com diferentes dados.', '# 1. O que são variáveis?\r\n\r\nAté agora, aprendemos a utilizar o `print()` para apresentar informações na tela. Porém, imagine que você precise utilizar o mesmo nome, idade ou pontuação várias vezes em um programa.\r\n\r\nSeria necessário escrever essas informações repetidamente?\r\n\r\nPara evitar isso, utilizamos as **variáveis**.\r\n\r\nUma variável é um espaço identificado por um nome, utilizado para armazenar um valor que pode ser acessado durante a execução de um programa.\r\n\r\nImagine uma caixa com uma etiqueta. A etiqueta representa o nome da variável, enquanto o conteúdo dentro da caixa representa o valor armazenado.\r\n\r\n# 2. Como as variáveis funcionam?\r\n\r\nEm Python, podemos criar uma variável utilizando um nome e atribuindo um valor a ela.\r\n\r\nObserve:\r\n\r\n```python\r\nnome = \"Ana\"\r\n```\r\n\r\nNesse exemplo:\r\n\r\n- `nome` é o identificador da variável.\r\n- `=` é o operador de atribuição.\r\n- `\"Ana\"` é o valor armazenado.\r\n\r\nIsso significa que criamos uma variável chamada `nome` e guardamos nela o texto `\"Ana\"`.\r\n\r\n# 3. Utilizando variáveis com print()\r\n\r\nDepois de criar uma variável, podemos utilizar seu nome para acessar o valor armazenado.\r\n\r\nExemplo:\r\n\r\n```python\r\nnome = \"Ana\"\r\n\r\nprint(nome)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nAna\r\n```\r\n\r\nObserve que utilizamos `nome` sem aspas dentro do `print()`. Isso acontece porque queremos acessar o conteúdo da variável, e não apresentar a palavra literalmente.\r\n\r\nCompare:\r\n\r\n```python\r\nnome = \"Ana\"\r\n\r\nprint(nome)\r\nprint(\"nome\")\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nAna\r\nnome\r\n```\r\n\r\nNo primeiro comando, o Python apresenta o valor armazenado. No segundo, apresenta exatamente o texto escrito entre aspas.\r\n\r\n# 4. Uma variável pode armazenar diferentes valores\r\n\r\nAs variáveis podem armazenar informações diferentes, como nomes, idades, pontuações e outros dados.\r\n\r\nExemplo:\r\n\r\n```python\r\nnome = \"Carlos\"\r\nidade = 18\r\npontuacao = 250\r\n\r\nprint(nome)\r\nprint(idade)\r\nprint(pontuacao)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\nCarlos\r\n18\r\n250\r\n```\r\n\r\nPerceba que cada variável possui um nome e armazena uma informação diferente.\r\n\r\n# 5. Os valores das variáveis podem mudar\r\n\r\nUma variável não precisa manter o mesmo valor durante toda a execução do programa.\r\n\r\nPodemos atribuir um novo valor a ela.\r\n\r\nExemplo:\r\n\r\n```python\r\npontos = 100\r\n\r\nprint(pontos)\r\n\r\npontos = 200\r\n\r\nprint(pontos)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n100\r\n200\r\n```\r\n\r\nInicialmente, a variável `pontos` armazenava 100. Depois, recebeu o valor 200.\r\n\r\nQuando um novo valor é atribuído, o valor anterior deixa de ser o valor atual daquela variável.\r\n\r\n# 6. Cuidados ao criar variáveis\r\n\r\nAo criar variáveis em Python, precisamos seguir algumas regras:\r\n\r\n- O nome deve começar com uma letra ou com o caractere `_`.\r\n- Não pode começar com um número.\r\n- Não pode conter espaços.\r\n- Não pode utilizar palavras reservadas da linguagem.\r\n- Letras maiúsculas e minúsculas fazem diferença.\r\n\r\nExemplos:\r\n\r\n**Nomes válidos:**\r\n- `nome`\r\n- `idade`\r\n- `pontuacao`\r\n- `nivel_jogador`\r\n- `_contador`\r\n\r\n**Nomes inválidos:**\r\n- `2nome`\r\n- `nome completo`\r\n- `class`\r\n\r\nTambém é recomendado utilizar nomes que indiquem claramente o que está sendo armazenado.\r\n\r\n# 7. Conclusão\r\n\r\nAs variáveis permitem armazenar e reutilizar informações durante a execução de um programa.\r\n\r\nElas são fundamentais para desenvolver sistemas, jogos, aplicativos e diversas outras soluções.\r\n\r\nA partir de agora, você poderá criar programas que trabalham com informações armazenadas, em vez de apenas apresentar mensagens fixas.\r\n\r\n**Uma variável transforma uma informação em algo que o programa pode utilizar e modificar.**', 11, 1, '2026-11-27 20:03:33'),
(18, 1, 'Criando e atribuindo valores às variáveis', 'Aprenda a criar variáveis em Python, atribuir valores, modificar informações armazenadas e compreender como as atribuições influenciam o funcionamento de um programa.', '# 1. Relembrando as variáveis\r\n\r\nUma variável é utilizada para armazenar informações que podem ser acessadas durante a execução de um programa.\r\n\r\nNa aula anterior, aprendemos que podemos criar uma variável utilizando um nome e atribuindo um valor a ela.\r\n\r\nExemplo:\r\n\r\n```python\r\nnome = \"Lucas\"\r\nidade = 18\r\n```\r\n\r\nNesse exemplo, criamos duas variáveis:\r\n\r\n- `nome` armazena o texto `\"Lucas\"`.\r\n- `idade` armazena o número `18`.\r\n\r\n# 2. O que significa atribuir um valor?\r\n\r\nAtribuir um valor significa armazenar uma informação em uma variável.\r\n\r\nEm Python, utilizamos o sinal de igual (`=`) para realizar essa operação.\r\n\r\nObserve:\r\n\r\n```python\r\npontuacao = 100\r\n```\r\n\r\nIsso significa que o valor 100 foi atribuído à variável `pontuacao`.\r\n\r\nÉ importante entender que o sinal `=` representa uma atribuição, e não uma comparação matemática de igualdade.\r\n\r\n# 3. Criando e atribuindo novos valores\r\n\r\nUma variável pode receber um valor diferente daquele que possuía anteriormente.\r\n\r\nExemplo:\r\n\r\n```python\r\nnivel = 1\r\nprint(nivel)\r\n\r\nnivel = 2\r\nprint(nivel)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n1\r\n2\r\n```\r\n\r\nPrimeiro, a variável recebe o valor 1. Depois, recebe o valor 2.\r\n\r\nA cada nova atribuição, o valor atual da variável é atualizado.\r\n\r\n# 4. Utilizando o valor anterior da variável\r\n\r\nTambém podemos utilizar o valor que já está armazenado em uma variável para calcular um novo valor.\r\n\r\nObserve:\r\n\r\n```python\r\nmoedas = 50\r\n\r\nmoedas = moedas + 20\r\n\r\nprint(moedas)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n70\r\n```\r\n\r\nO Python realiza as seguintes etapas:\r\n\r\n1. Armazena 50 em `moedas`.\r\n2. Recupera o valor atual da variável.\r\n3. Soma 20 ao valor armazenado.\r\n4. Guarda o resultado novamente em `moedas`.\r\n\r\nPor isso, o resultado final é 70.\r\n\r\n# 5. Diferentes formas de atualizar variáveis\r\n\r\nPodemos atualizar variáveis utilizando diferentes operações matemáticas.\r\n\r\nExemplos:\r\n\r\n```python\r\nvida = 100\r\nvida = vida - 30\r\nprint(vida)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n70\r\n```\r\n\r\nTambém podemos multiplicar ou dividir valores:\r\n\r\n```python\r\npontos = 10\r\npontos = pontos * 3\r\nprint(pontos)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n30\r\n```\r\n\r\n```python\r\nquantidade = 40\r\nquantidade = quantidade / 2\r\nprint(quantidade)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n20.0\r\n```\r\n\r\nEssas operações permitem que os programas atualizem informações de acordo com as necessidades de cada situação.\r\n\r\n# 6. Atribuição simplificada\r\n\r\nPython também permite atualizar variáveis utilizando operadores de atribuição simplificada.\r\n\r\nObserve:\r\n\r\n```python\r\npontos = 100\r\npontos += 20\r\n\r\nprint(pontos)\r\n```\r\n\r\nSaída:\r\n\r\n```text\r\n120\r\n```\r\n\r\nO operador `+=` adiciona um valor ao conteúdo atual da variável.\r\n\r\nExistem outros operadores semelhantes:\r\n\r\n- `+=` adiciona um valor.\r\n- `-=` subtrai um valor.\r\n- `*=` multiplica um valor.\r\n- `/=` divide um valor.\r\n\r\nPor exemplo, `pontos -= 10` equivale a `pontos = pontos - 10`.\r\n\r\n# 7. Conclusão\r\n\r\nCriar e atribuir valores às variáveis é uma habilidade essencial na programação.\r\n\r\nAprendemos que uma variável pode receber um valor inicial, ser atualizada e participar de operações que modificam seu conteúdo.\r\n\r\nEsses recursos permitem desenvolver programas mais dinâmicos, capazes de acompanhar mudanças e realizar cálculos.\r\n\r\n**Uma variável não serve apenas para guardar informações: ela também permite trabalhar com elas durante a execução do programa.**', 12, 1, '2026-11-27 20:07:15'),
(19, 1, 'Conhecendo os tipos de dados', 'Aprenda a identificar os principais tipos de dados utilizados em Python, compreendendo as diferenças entre textos, números inteiros, números decimais e valores lógicos.', '# Conhecendo os tipos de dados\r\n\r\nNas aulas anteriores, aprendemos que as **variáveis** armazenam informações e que podemos atribuir ou modificar seus valores durante a execução de um programa.\r\n\r\nMas você sabia que nem todas as informações são iguais?\r\n\r\nEm Python, cada valor possui um **tipo de dado**, que determina a natureza daquela informação e como ela pode ser utilizada pelo programa.\r\n\r\nPor exemplo, um nome é diferente de uma idade, assim como uma idade é diferente de um preço.\r\n\r\n## 1. O que são tipos de dados?\r\n\r\nOs tipos de dados indicam que tipo de informação uma variável está armazenando.\r\n\r\nImagine um jogo em que precisamos guardar:\r\n\r\n- O nome do personagem;\r\n- A quantidade de vidas;\r\n- A pontuação;\r\n- Se uma missão foi concluída.\r\n\r\nCada informação possui uma natureza diferente. Por isso, o Python trabalha com diferentes tipos de dados.\r\n\r\n## 2. Tipo String (str) — Textos\r\n\r\nO tipo `str` é utilizado para armazenar textos, como nomes, frases e palavras.\r\n\r\nPara criar um texto em Python, utilizamos aspas simples ou duplas.\r\n\r\nExemplo:\r\n\r\n```python\r\nnome = \"Goku\"\r\npersonagem = \'Guerreiro Saiyajin\'\r\n\r\nprint(nome)\r\nprint(personagem)\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\nGoku\r\nGuerreiro Saiyajin\r\n```\r\n\r\nObserve que os valores estão entre aspas. Isso indica ao Python que estamos armazenando textos.\r\n\r\n## 3. Tipo Integer (int) — Números inteiros\r\n\r\nO tipo `int` representa números inteiros, ou seja, números sem casas decimais.\r\n\r\nExemplos:\r\n\r\n```python\r\nidade = 18\r\nvidas = 3\r\npontos = 1500\r\n\r\nprint(idade)\r\nprint(vidas)\r\nprint(pontos)\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\n18\r\n3\r\n1500\r\n```\r\n\r\nDiferentemente dos textos, os números inteiros não precisam de aspas.\r\n\r\n## 4. Tipo Float (float) — Números decimais\r\n\r\nO tipo `float` representa números que possuem casas decimais.\r\n\r\nEm Python, utilizamos o ponto para separar a parte inteira da parte decimal.\r\n\r\nExemplo:\r\n\r\n```python\r\npreco = 19.90\r\naltura = 1.75\r\ntemperatura = 36.5\r\n\r\nprint(preco)\r\nprint(altura)\r\nprint(temperatura)\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\n19.9\r\n1.75\r\n36.5\r\n```\r\n\r\nPerceba que Python pode retirar o zero final de um número decimal ao exibi-lo. Isso não altera seu valor.\r\n\r\n## 5. Tipo Boolean (bool) — Verdadeiro ou falso\r\n\r\nO tipo `bool` representa valores lógicos. Ele possui apenas duas possibilidades:\r\n\r\n- `True`: verdadeiro.\r\n- `False`: falso.\r\n\r\nEsses valores são muito utilizados para representar condições e situações dentro de programas.\r\n\r\nExemplo:\r\n\r\n```python\r\nmissao_concluida = True\r\npersonagem_derrotado = False\r\n\r\nprint(missao_concluida)\r\nprint(personagem_derrotado)\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\nTrue\r\nFalse\r\n```\r\n\r\nAtenção: em Python, `True` e `False` começam com letras maiúsculas e não utilizam aspas.\r\n\r\n## 6. Como descobrir o tipo de uma informação?\r\n\r\nPython possui uma função chamada `type()`, que permite descobrir o tipo de dado armazenado em uma variável.\r\n\r\nObserve:\r\n\r\n```python\r\nnome = \"Goku\"\r\nvidas = 3\r\npreco = 19.90\r\nmissao_concluida = True\r\n\r\nprint(type(nome))\r\nprint(type(vidas))\r\nprint(type(preco))\r\nprint(type(missao_concluida))\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\n<class \'str\'>\r\n<class \'int\'>\r\n<class \'float\'>\r\n<class \'bool\'>\r\n```\r\n\r\nA função `type()` ajuda a identificar como o Python está interpretando cada informação.\r\n\r\n## 7. Por que os tipos de dados são importantes?\r\n\r\nImagine que estamos desenvolvendo um jogo e precisamos armazenar o nome de um personagem, sua quantidade de vidas e o preço de um item.\r\n\r\nCada informação precisa ser representada adequadamente:\r\n\r\n| Informação | Tipo de dado |\r\n|---|---|\r\n| Nome do personagem | `str` |\r\n| Quantidade de vidas | `int` |\r\n| Preço de um item | `float` |\r\n| Missão concluída | `bool` |\r\n\r\nUtilizar os tipos corretamente ajuda a evitar erros e permite que o programa trabalhe com as informações de maneira adequada.\r\n\r\n## Conclusão\r\n\r\nNesta aula, conhecemos quatro tipos fundamentais de dados em Python:\r\n\r\n- `str`: armazena textos.\r\n- `int`: armazena números inteiros.\r\n- `float`: armazena números decimais.\r\n- `bool`: armazena valores verdadeiros ou falsos.\r\n\r\nTambém aprendemos a utilizar `type()` para descobrir o tipo de uma informação.\r\n\r\nNa próxima aula, vamos aprender a receber informações diretamente do usuário utilizando `input()` e realizar operações com esses dados.', 13, 1, '2026-11-27 20:09:45'),
(20, 1, 'Recebendo informações com input() e realizando operações básicas', 'Aprenda a receber informações digitadas pelo usuário com input(), armazenar esses dados em variáveis, converter tipos de dados e realizar operações matemáticas para desenvolver programas interativos.', '# Recebendo informações com input() e realizando operações básicas\r\n\r\nAté agora, aprendemos a criar variáveis, armazenar informações e exibir resultados utilizando `print()`.\r\n\r\nMas imagine um programa que sempre apresenta as mesmas informações. Seria muito mais interessante se o usuário pudesse digitar seus próprios dados e interagir com o sistema, não é?\r\n\r\nÉ exatamente isso que vamos aprender nesta aula!\r\n\r\n## 1. O que é input()?\r\n\r\nA função `input()` permite que um programa receba informações digitadas pelo usuário durante sua execução.\r\n\r\nEnquanto `print()` exibe informações na tela, `input()` permite que o usuário envie informações para o programa.\r\n\r\nObserve:\r\n\r\n```python\r\nnome = input(\"Digite seu nome: \")\r\n\r\nprint(\"Olá,\", nome)\r\n```\r\n\r\n**Exemplo de execução:**\r\n\r\n```text\r\nDigite seu nome: Lucas\r\nOlá, Lucas\r\n```\r\n\r\nVeja o que aconteceu:\r\n\r\n1. O programa exibiu a mensagem \"Digite seu nome:\".\r\n2. O usuário digitou \"Lucas\".\r\n3. O valor digitado foi armazenado na variável `nome`.\r\n4. O programa utilizou `print()` para apresentar uma mensagem com o nome recebido.\r\n\r\nAssim, o programa deixa de trabalhar apenas com informações definidas pelo programador e passa a receber dados de quem está utilizando o sistema.\r\n\r\n## 2. O input() sempre recebe um texto\r\n\r\nExiste um detalhe muito importante: em Python, a função `input()` recebe os dados digitados como texto, ou seja, como tipo `str`.\r\n\r\nObserve:\r\n\r\n```python\r\nidade = input(\"Digite sua idade: \")\r\n\r\nprint(type(idade))\r\n```\r\n\r\nSe o usuário digitar `18`, a saída será:\r\n\r\n```text\r\n<class \'str\'>\r\n```\r\n\r\nMesmo que o usuário tenha digitado um número, o Python o interpreta como texto.\r\n\r\nIsso significa que precisamos converter o valor quando quisermos utilizá-lo em operações matemáticas.\r\n\r\n## 3. Convertendo informações com int() e float()\r\n\r\nPython possui funções que permitem transformar um tipo de dado em outro.\r\n\r\nAs duas conversões mais utilizadas neste momento são:\r\n\r\n- `int()`: converte um valor para número inteiro.\r\n- `float()`: converte um valor para número decimal.\r\n\r\n### Convertendo para inteiro\r\n\r\nObserve:\r\n\r\n```python\r\nidade = int(input(\"Digite sua idade: \"))\r\n\r\nprint(idade + 1)\r\n```\r\n\r\nSe o usuário digitar `18`, o programa exibirá:\r\n\r\n```text\r\nDigite sua idade: 18\r\n19\r\n```\r\n\r\nA função `int()` transforma o texto recebido em um número inteiro. Assim, podemos realizar operações matemáticas.\r\n\r\n### Convertendo para decimal\r\n\r\nQuando precisamos receber números com casas decimais, utilizamos `float()`.\r\n\r\n```python\r\npreco = float(input(\"Digite o preço: \"))\r\n\r\nprint(preco)\r\n```\r\n\r\nSe o usuário digitar `19.90`, o programa receberá esse valor como um número decimal.\r\n\r\n**Atenção:** para informar números decimais em Python, utilizamos ponto, e não vírgula.\r\n\r\n## 4. Realizando operações matemáticas\r\n\r\nAgora que sabemos receber e converter informações, podemos realizar cálculos utilizando os operadores matemáticos.\r\n\r\n| Operador | Operação | Exemplo |\r\n|---|---|---|\r\n| `+` | Adição | `10 + 5` |\r\n| `-` | Subtração | `10 - 5` |\r\n| `*` | Multiplicação | `10 * 5` |\r\n| `/` | Divisão | `10 / 5` |\r\n| `**` | Potenciação | `2 ** 3` |\r\n| `//` | Divisão inteira | `10 // 3` |\r\n| `%` | Resto da divisão | `10 % 3` |\r\n\r\nObserve um exemplo utilizando informações digitadas pelo usuário:\r\n\r\n```python\r\nnumero1 = int(input(\"Digite o primeiro número: \"))\r\nnumero2 = int(input(\"Digite o segundo número: \"))\r\n\r\nsoma = numero1 + numero2\r\n\r\nprint(\"Resultado:\", soma)\r\n```\r\n\r\n**Exemplo de execução:**\r\n\r\n```text\r\nDigite o primeiro número: 10\r\nDigite o segundo número: 5\r\nResultado: 15\r\n```\r\n\r\nO programa recebeu dois números, armazenou cada um em uma variável, realizou a adição e apresentou o resultado.\r\n\r\n## 5. Utilizando diferentes operações no mesmo programa\r\n\r\nPodemos realizar várias operações utilizando os mesmos valores.\r\n\r\n```python\r\nnumero1 = 20\r\nnumero2 = 5\r\n\r\nprint(\"Adição:\", numero1 + numero2)\r\nprint(\"Subtração:\", numero1 - numero2)\r\nprint(\"Multiplicação:\", numero1 * numero2)\r\nprint(\"Divisão:\", numero1 / numero2)\r\n```\r\n\r\n**Saída esperada:**\r\n\r\n```text\r\nAdição: 25\r\nSubtração: 15\r\nMultiplicação: 100\r\nDivisão: 4.0\r\n```\r\n\r\nPerceba que não precisamos criar novas variáveis para cada cálculo. Podemos utilizar os valores armazenados diretamente nas operações.\r\n\r\n## 6. Cuidado com a conversão dos dados!\r\n\r\nUm erro bastante comum entre iniciantes é tentar realizar operações matemáticas com valores recebidos por `input()` sem convertê-los.\r\n\r\nObserve:\r\n\r\n```python\r\nnumero1 = input(\"Digite um número: \")\r\nnumero2 = input(\"Digite outro número: \")\r\n\r\nprint(numero1 + numero2)\r\n```\r\n\r\nSe o usuário digitar `10` e `5`, o resultado será:\r\n\r\n```text\r\n105\r\n```\r\n\r\nPor quê?\r\n\r\nPorque os dois valores foram recebidos como textos. Nesse caso, o operador `+` juntou os textos em vez de realizar uma adição.\r\n\r\nPara corrigir:\r\n\r\n```python\r\nnumero1 = int(input(\"Digite um número: \"))\r\nnumero2 = int(input(\"Digite outro número: \"))\r\n\r\nprint(numero1 + numero2)\r\n```\r\n\r\nAgora, com as mesmas entradas, o resultado será:\r\n\r\n```text\r\n15\r\n```\r\n\r\nEssa diferença é fundamental para evitar erros em programas que recebem informações dos usuários.\r\n\r\n## 7. Construindo programas interativos\r\n\r\nCom os conhecimentos desta região, já conseguimos desenvolver pequenos programas que recebem informações, realizam cálculos e apresentam resultados.\r\n\r\nObserve um exemplo que calcula a pontuação final de um jogador:\r\n\r\n```python\r\nnome = input(\"Nome do jogador: \")\r\npontos = int(input(\"Pontuação inicial: \"))\r\nbonus = int(input(\"Pontos extras: \"))\r\n\r\ntotal = pontos + bonus\r\n\r\nprint(\"Jogador:\", nome)\r\nprint(\"Pontuação final:\", total)\r\n```\r\n\r\n**Exemplo de execução:**\r\n\r\n```text\r\nNome do jogador: Lucas\r\nPontuação inicial: 100\r\nPontos extras: 50\r\nJogador: Lucas\r\nPontuação final: 150\r\n```\r\n\r\nNesse exemplo, utilizamos:\r\n\r\n- `input()` para receber informações;\r\n- `int()` para converter os números;\r\n- Variáveis para armazenar os dados;\r\n- `+` para realizar a adição;\r\n- `print()` para apresentar o resultado.\r\n\r\n## Conclusão\r\n\r\nNesta aula, aprendemos a receber informações com `input()`, converter textos em números utilizando `int()` e `float()` e realizar operações matemáticas em Python.\r\n\r\nAgora você já conhece os fundamentos necessários para desenvolver programas simples e interativos.\r\n\r\nAo longo da Região 1, aprendemos a pensar logicamente, organizar algoritmos, identificar erros, conhecer variáveis, trabalhar com tipos de dados, receber informações e produzir resultados.\r\n\r\n**Você concluiu os fundamentos da programação em Python!**', 14, 1, '2026-11-27 20:14:37'),
(37, 3, 'Por que precisamos repetir instruções?', 'Entenda por que repetir comandos manualmente é ineficiente e como identificar situações em que uma repetição resolve o problema.', 'Nesta aula, você vai perceber que muitos problemas de programação possuem uma mesma ação que precisa acontecer várias vezes. Fazer cada comando manualmente aumenta o código e também a chance de erro.\n\nUma repetição permite descrever uma regra que será executada várias vezes. Antes de aprender a escrever um laço, é importante reconhecer quando existe um padrão de repetição.\n\nExemplo:\nprint(\"Passo 1\")\nprint(\"Passo 2\")\nprint(\"Passo 3\")\n\nEsse código funciona, mas se fossem 100 passos, escrever 100 comandos seria pouco eficiente. A ideia dos laços é justamente evitar esse trabalho repetitivo.\n\nNesta região, você vai aprender o laço for, o range(), contadores, acumuladores e for dentro de for.', 1, 1, '2026-12-01 19:50:30'),
(38, 3, 'Conhecendo o laço for', 'Aprenda a estrutura básica do for e compreenda como uma instrução pode ser executada várias vezes.', 'O for é usado quando queremos repetir uma sequência de instruções para cada valor de uma sequência de repetição.\n\nUma forma simples de começar é:\nfor i in range(3):\n    print(\"Avançar\")\n\nO bloco indentado pertence ao for. Nesse exemplo, \"Avançar\" será exibido três vezes.\n\nA variável i recebe, a cada repetição, um valor produzido pelo range(). Ela pode ter outro nome, mas é comum usar i em exemplos simples.\n\nA quantidade de repetições depende dos valores fornecidos ao range().', 2, 1, '2026-12-01 19:50:30');
INSERT INTO `aulas` (`id`, `regiao_id`, `titulo`, `resumo`, `conteudo`, `ordem`, `publicada`, `criado_em`) VALUES
(39, 3, 'Entendendo o funcionamento do range()', 'Aprenda como o range() produz valores e como definir início, fim e passo.', 'O range() produz uma sequência de números que pode ser usada pelo for.\n\nCom um argumento:\nrange(5)\nproduz 0, 1, 2, 3 e 4.\n\nObserve que o 5 não entra na sequência.\n\nTambém podemos indicar início e fim:\nrange(2, 6)\nproduz 2, 3, 4 e 5.\n\nE podemos indicar um passo:\nrange(2, 10, 2)\nproduz 2, 4, 6 e 8.\n\nO terceiro valor define quanto avançamos a cada repetição.', 3, 1, '2026-12-01 19:50:30'),
(40, 3, 'Controlando a quantidade de repetições', 'Use diferentes formas de range() para controlar exatamente quantas vezes um bloco será executado.', 'Agora que você conhece o range(), pode controlar melhor as repetições.\n\nExemplos:\nrange(4) -> quatro valores: 0, 1, 2, 3\nrange(3, 7) -> quatro valores: 3, 4, 5, 6\nrange(0, 10, 2) -> cinco valores: 0, 2, 4, 6, 8\n\nO número de repetições não deve ser confundido com o maior número produzido pelo range().\n\nPara resolver problemas, pense primeiro nos valores que precisam aparecer e só depois escolha o range() adequado.', 4, 1, '2026-12-01 19:50:30'),
(41, 3, 'Trabalhando com contadores', 'Aprenda a usar uma variável para contar quantas vezes uma situação acontece dentro de um laço.', 'Um contador é uma variável que começa com um valor e é atualizada durante as repetições.\n\nExemplo:\ncontador = 0\n\nfor i in range(4):\n    contador = contador + 1\n\nprint(contador)\n\nA cada repetição, o contador aumenta em 1. Ao final, ele representa quantas vezes a atualização aconteceu.\n\nA posição da atualização é importante. Se o contador for alterado antes ou depois de outra instrução, o resultado pode mudar.\n\nNesta aula, o objetivo é entender o estado da variável enquanto o laço avança.', 5, 1, '2026-12-01 19:50:30'),
(42, 3, 'Trabalhando com acumuladores', 'Aprenda a acumular valores durante um for para calcular somas e outros resultados progressivos.', 'Um acumulador guarda um resultado que vai sendo atualizado a cada repetição.\n\nExemplo:\ntotal = 0\n\nfor i in range(1, 5):\n    total = total + i\n\nprint(total)\n\nOs valores 1, 2, 3 e 4 são somados ao total. O resultado final é 10.\n\nA diferença principal é:\n- contador: normalmente aumenta para registrar quantidade;\n- acumulador: atualiza um resultado usando os valores processados.\n\nUm acumulador precisa ser inicializado antes do laço.', 6, 1, '2026-12-01 19:50:30'),
(43, 3, 'Utilizando for dentro de for', 'Aprenda a usar laços aninhados para resolver problemas que possuem dois níveis de repetição.', 'Um for pode estar dentro de outro for. Isso é chamado de laço aninhado.\n\nExemplo:\nfor linha in range(2):\n    for coluna in range(3):\n        print(\"X\")\n\nO laço interno executa todas as suas repetições para cada repetição do laço externo.\n\nAssim, o exemplo executa o print 2 x 3 = 6 vezes.\n\nPara analisar um laço aninhado, observe primeiro quantas vezes o laço externo executa e depois quantas vezes o interno executa para cada volta externa.', 7, 1, '2026-12-01 19:50:30'),
(44, 3, 'Resolvendo problemas com o laço for', 'Combine for, range(), contadores e acumuladores para resolver problemas de programação com repetição.', 'Nesta aula, você vai juntar os conhecimentos da região.\n\nPara resolver um problema com for, siga uma estratégia:\n1. Identifique o que precisa ser repetido.\n2. Determine os valores que o range() deve produzir.\n3. Decida se precisa de um contador ou acumulador.\n4. Inicialize as variáveis antes do laço.\n5. Atualize essas variáveis dentro do ponto correto do laço.\n6. Confira o resultado final.\n\nExemplo:\nsoma = 0\nfor numero in range(1, 6):\n    soma = soma + numero\nprint(soma)\n\nO programa acumula 1 + 2 + 3 + 4 + 5 e imprime 15.\n\nO desafio agora é escolher a estrutura de repetição adequada, e não apenas decorar a sintaxe.', 8, 1, '2026-12-01 19:50:30'),
(45, 4, 'Conhecendo repetições condicionais', 'Entenda por que algumas repetições precisam continuar enquanto uma condição for verdadeira e conheça a ideia de repetição condicional.', 'Nesta aula, você vai conhecer as repetições condicionais. Diferentemente de uma repetição com quantidade previamente definida, uma repetição condicional continua enquanto uma condição for verdadeira. Essa ideia prepara você para trabalhar com o laço while.', 1, 1, '2026-12-01 19:50:31'),
(46, 4, 'Aprendendo o while', 'Aprenda a estrutura básica do laço while e como uma condição controla suas repetições.', 'O while executa um bloco de código enquanto sua condição for verdadeira. A condição é verificada antes de cada repetição. Por isso, é importante que o programa tenha uma forma de alterar os valores envolvidos na condição quando isso for necessário.', 2, 1, '2026-12-01 19:50:31'),
(47, 4, 'Entendendo as condições de parada', 'Aprenda a identificar e construir condições que fazem uma repetição terminar no momento correto.', 'Uma repetição precisa ter uma condição de parada clara. Ao analisar um while, observe qual condição mantém o laço funcionando e o que fará essa condição deixar de ser verdadeira.', 3, 1, '2026-12-01 19:50:31'),
(48, 4, 'Atualizando variáveis dentro de repetições', 'Use variáveis dentro do while e atualize seus valores para controlar o andamento da repetição.', 'Variáveis podem controlar quantas vezes um while será executado. Atualizar a variável dentro do laço permite que a condição mude ao longo das repetições.', 4, 1, '2026-12-01 19:50:31'),
(49, 4, 'Identificando e evitando loops infinitos', 'Aprenda a reconhecer situações em que um while nunca alcança sua condição de parada.', 'Um loop infinito acontece quando a condição de um while permanece verdadeira indefinidamente. Para evitar isso, verifique se existe uma mudança dentro do laço capaz de levar a condição até o momento de parada.', 5, 1, '2026-12-01 19:50:31'),
(50, 4, 'Conhecendo break e continue', 'Aprenda a interromper uma repetição com break e a pular para a próxima repetição com continue.', 'O break encerra imediatamente o laço. O continue interrompe apenas a repetição atual e faz o programa seguir para a próxima verificação do laço. Use esses comandos com cuidado para manter o comportamento do programa compreensível.', 6, 1, '2026-12-01 19:50:31'),
(51, 4, 'Diferenças entre for e while', 'Compare for e while e escolha a estrutura adequada para diferentes situações.', 'O for é especialmente útil quando trabalhamos com uma sequência ou com uma quantidade de repetições conhecida. O while é útil quando a repetição depende de uma condição que pode mudar durante a execução.', 7, 1, '2026-12-01 19:50:31'),
(52, 4, 'Resolvendo problemas com o while', 'Combine condições, variáveis, while, break e continue para resolver problemas de repetição.', 'Nesta aula, você vai aplicar os conhecimentos da região para analisar problemas que exigem repetição condicional, controle de variáveis e decisões sobre quando continuar ou interromper o laço.', 8, 1, '2026-12-01 19:50:31'),
(53, 2, '01 — O que são decisões na programação?', 'Entenda por que programas precisam escolher caminhos diferentes e como uma condição orienta uma decisão.', 'OBJETIVO DA AULA\r\nAo final desta aula, você será capaz de identificar situações em que um programa precisa tomar decisões e reconhecer uma condição como uma regra que pode ser verdadeira ou falsa.\r\n\r\nA IDEIA DE DECIDIR\r\nUm programa não precisa executar sempre as mesmas ações. Dependendo dos dados recebidos, ele pode seguir caminhos diferentes. Uma decisão acontece quando o programa verifica uma condição e, com base no resultado, decide se uma ação deve acontecer.\r\n\r\nExemplo do Vale:\r\nSe a ponte estiver aberta, atravesse.\r\nSe a ponte não estiver aberta, permaneça no caminho seguro.\r\n\r\nA condição é \"a ponte está aberta?\". Ela precisa ser avaliada para que o programa saiba qual caminho seguir.\r\n\r\nVERDADEIRO OU FALSO\r\nCondições produzem um resultado lógico: verdadeiro ou falso. Esse resultado é o que permite que uma estrutura de decisão escolha um caminho.\r\n\r\nExemplo em Python:\r\nidade = 20\r\nprint(idade >= 18)\r\n\r\nO resultado é True porque 20 é maior ou igual a 18.\r\n\r\nDECISÃO NÃO É A MESMA COISA QUE REPETIÇÃO\r\nUma decisão escolhe entre caminhos. Uma repetição faz uma instrução acontecer várias vezes. Neste momento, concentre-se em reconhecer quando o problema pede uma escolha.\r\n\r\nCOMO PENSAR ANTES DO CÓDIGO\r\n1. Descubra qual informação será analisada.\r\n2. Transforme a regra em uma condição.\r\n3. Pergunte: em que situação a ação deve acontecer?\r\n4. Só então escreva o código.\r\n\r\nRESUMO\r\nUma decisão depende de uma condição. A condição pode ser verdadeira ou falsa, e o programa usa esse resultado para escolher o comportamento adequado.', 1, 1, '2026-12-01 19:54:26'),
(54, 2, '02 — Conhecendo os operadores de comparação', 'Aprenda a comparar valores usando ==, !=, >, <, >= e <= e interprete o resultado dessas comparações.', 'OBJETIVO DA AULA\r\nAprender a comparar valores e prever o resultado de expressões de comparação.\r\n\r\nOPERADORES DE COMPARAÇÃO\r\n== significa \"é igual a\".\r\n!= significa \"é diferente de\".\r\n> significa \"é maior que\".\r\n< significa \"é menor que\".\r\n>= significa \"é maior ou igual a\".\r\n<= significa \"é menor ou igual a\".\r\n\r\nExemplos:\r\n8 == 8  → True\r\n8 != 8  → False\r\n10 > 7  → True\r\n3 < 1   → False\r\n5 >= 5  → True\r\n4 <= 2  → False\r\n\r\nO CUIDADO COM = E ==\r\nO símbolo = é usado para atribuir um valor a uma variável. Já == compara dois valores.\r\n\r\nidade = 18\r\nidade == 18\r\n\r\nNa primeira linha, 18 é colocado na variável. Na segunda, perguntamos se o valor é igual a 18.\r\n\r\nCOMPARANDO TEXTOS\r\nTambém podemos comparar textos.\r\n\r\nnome = \"Lia\"\r\nprint(nome == \"Lia\")\r\n\r\nO resultado é True.\r\n\r\nLEIA A EXPRESSÃO INTEIRA\r\nEm uma comparação, não olhe apenas para os números. Observe o operador e pergunte exatamente o que ele está verificando.\r\n\r\nRESUMO\r\nOperadores de comparação produzem True ou False. Eles são a base para construir condições de decisão.', 2, 1, '2026-12-01 19:54:26'),
(55, 2, '03 — Aprendendo o if', 'Use if para executar uma ação somente quando uma condição for verdadeira.', 'OBJETIVO DA AULA\r\nAprender a escrever e interpretar decisões simples com if.\r\n\r\nESTRUTURA DO IF\r\nA forma básica é:\r\n\r\nif condição:\r\n    instrução\r\n\r\nExemplo:\r\nidade = 20\r\nif idade >= 18:\r\n    print(\"Entrada liberada\")\r\n\r\nComo 20 >= 18 é True, a mensagem aparece.\r\n\r\nINDENTAÇÃO\r\nAs instruções que pertencem ao if precisam estar recuadas. A indentação mostra quais linhas dependem da condição.\r\n\r\nExemplo:\r\nchuva = 1\r\nif chuva == 1:\r\n    print(\"Leve o guarda-chuva\")\r\nprint(\"Fim da verificação\")\r\n\r\nA última linha acontece independentemente do if.\r\n\r\nIF NÃO SIGNIFICA \"SEMPRE FAÇA\"\r\nO if executa seu bloco somente quando a condição for verdadeira. Se ela for falsa, o bloco é ignorado. Ainda não estamos definindo um caminho alternativo; isso será estudado na próxima aula.\r\n\r\nESTRATÉGIA DE LEITURA\r\nPara entender um if, faça três perguntas:\r\n1. Qual é a condição?\r\n2. Ela é True ou False?\r\n3. Quais linhas estão dentro do bloco?\r\n\r\nRESUMO\r\nif permite que uma ação aconteça somente quando uma condição é verdadeira.', 3, 1, '2026-12-01 19:54:26'),
(56, 2, '04 — Aprendendo o else', 'Aprenda a criar um caminho alternativo quando a condição do if for falsa.', 'OBJETIVO DA AULA\r\nUsar if e else para representar dois caminhos possíveis.\r\n\r\nESTRUTURA\r\nif condição:\r\n    caminho_verdadeiro\r\nelse:\r\n    caminho_falso\r\n\r\nExemplo:\r\nidade = 16\r\nif idade >= 18:\r\n    print(\"Entrada liberada\")\r\nelse:\r\n    print(\"Entrada negada\")\r\n\r\nComo a condição é falsa, o bloco do else é executado.\r\n\r\nUM CAMINHO POR VEZ\r\nEm uma estrutura simples de if/else, apenas um dos dois blocos será executado: o do if quando a condição for verdadeira ou o do else quando for falsa.\r\n\r\nESCOLHENDO A CONDIÇÃO\r\nA regra precisa representar o que realmente foi pedido. Se o problema diz \"idade maior ou igual a 18\", usar idade > 18 mudaria o resultado para alguém com exatamente 18 anos.\r\n\r\nEXEMPLO DE FRONTEIRA\r\npontuacao = 60\r\nif pontuacao >= 60:\r\n    print(\"Aprovado\")\r\nelse:\r\n    print(\"Recuperação\")\r\n\r\nA pontuação 60 entra no primeiro caminho porque >= inclui o próprio 60.\r\n\r\nRESUMO\r\nelse fornece uma alternativa para o caso em que a condição do if é falsa.', 4, 1, '2026-12-01 19:54:26'),
(57, 2, '05 — Conhecendo o elif', 'Aprenda a tratar mais de duas possibilidades usando elif e organize decisões em faixas sem sobreposição.', 'OBJETIVO DA AULA\r\nUsar elif quando um problema possui três ou mais caminhos possíveis.\r\n\r\nESTRUTURA\r\nif primeira_condição:\r\n    caminho_1\r\nelif segunda_condição:\r\n    caminho_2\r\nelse:\r\n    caminho_final\r\n\r\nExemplo:\r\npontos = 72\r\nif pontos >= 90:\r\n    print(\"Ouro\")\r\nelif pontos >= 70:\r\n    print(\"Prata\")\r\nelse:\r\n    print(\"Bronze\")\r\n\r\nO programa testa de cima para baixo. Quando encontra a primeira condição verdadeira, executa aquele bloco e ignora os demais caminhos da cadeia.\r\n\r\nA ORDEM IMPORTA\r\nConsidere:\r\nif pontos >= 70:\r\n    print(\"Prata\")\r\nelif pontos >= 90:\r\n    print(\"Ouro\")\r\n\r\nCom 95 pontos, a primeira condição já é verdadeira. Por isso \"Ouro\" nunca será alcançado. As condições mais específicas precisam estar na ordem correta.\r\n\r\nFAIXAS\r\nAo criar faixas, pense nas fronteiras. Uma faixa pode ser de 0 a 59, outra de 60 a 89 e outra de 90 em diante.\r\n\r\nRESUMO\r\nelif permite adicionar alternativas. A cadeia é avaliada de cima para baixo e a primeira condição verdadeira determina o caminho.', 5, 1, '2026-12-01 19:54:27'),
(58, 2, '06 — Utilizando operadores lógicos and, or e not', 'Combine condições com and, or e not para expressar regras mais completas.', 'OBJETIVO DA AULA\r\nAprender a combinar condições sem precisar criar decisões desnecessariamente grandes.\r\n\r\nAND\r\nand exige que as duas condições sejam verdadeiras.\r\n\r\nidade >= 18 and ingresso == 1\r\n\r\nA expressão só será True se as duas partes forem True.\r\n\r\nOR\r\nor precisa de pelo menos uma condição verdadeira.\r\n\r\nchuva == 1 or tempestade == 1\r\n\r\nSe qualquer uma das duas for verdadeira, o resultado é True.\r\n\r\nNOT\r\nnot inverte o valor lógico.\r\n\r\nnot False  → True\r\nnot True   → False\r\n\r\nEXEMPLO\r\nidade = 20\r\npossui_ingresso = 1\r\nif idade >= 18 and possui_ingresso == 1:\r\n    print(\"Entrada liberada\")\r\n\r\nA entrada só é liberada quando as duas exigências são atendidas.\r\n\r\nCOMO EVITAR CONFUSÃO\r\nDivida a regra em pequenas partes e avalie cada condição antes de combinar os resultados.\r\n\r\nRESUMO\r\nand significa \"as duas\", or significa \"pelo menos uma\" e not inverte o resultado lógico.', 6, 1, '2026-12-01 19:54:27'),
(59, 2, '07 — Criando condições dentro de outras condições', 'Use decisões aninhadas quando uma segunda verificação só fizer sentido depois da primeira.', 'OBJETIVO DA AULA\r\nEntender quando uma decisão dentro de outra decisão deixa o algoritmo mais fiel ao problema.\r\n\r\nDECISÃO ANINHADA\r\nUma estrutura pode conter outra:\r\n\r\nif idade >= 18:\r\n    if ingresso == 1:\r\n        print(\"Entrada liberada\")\r\n    else:\r\n        print(\"Falta ingresso\")\r\nelse:\r\n    print(\"Idade insuficiente\")\r\n\r\nA segunda condição só é analisada quando a primeira é verdadeira.\r\n\r\nQUANDO ANINHAR\r\nO aninhamento faz sentido quando existe uma dependência entre as decisões. Primeiro verificamos uma condição geral; depois, dentro daquele caminho, fazemos uma pergunta mais específica.\r\n\r\nATENÇÃO À INDENTAÇÃO\r\nCada nível de decisão cria um novo nível de indentação. Uma linha no bloco errado pode mudar completamente o comportamento do programa.\r\n\r\nNEM TUDO PRECISA SER ANINHADO\r\nÀs vezes uma regra pode ser escrita com and. Por exemplo, \"idade >= 18 e ingresso == 1\" pode ser representada por uma única condição combinada. Escolha a estrutura que deixa a regra mais clara.\r\n\r\nRESUMO\r\nCondições aninhadas permitem tomar uma decisão somente depois que outra condição foi satisfeita. A indentação define a relação entre os blocos.', 7, 1, '2026-12-01 19:54:27'),
(60, 2, '08 — Resolvendo problemas com estruturas condicionais', 'Combine comparações, if, elif, else e operadores lógicos para resolver problemas contextualizados.', 'OBJETIVO DA AULA\r\nResolver problemas completos escolhendo condições adequadas, ordenando alternativas e verificando casos de fronteira.\r\n\r\nANTES DE PROGRAMAR\r\n1. Liste os dados de entrada.\r\n2. Liste as possíveis respostas.\r\n3. Transforme cada regra em uma condição.\r\n4. Verifique casos de fronteira, como exatamente 18 anos ou exatamente 60 pontos.\r\n5. Só depois escreva o código.\r\n\r\nEXEMPLO\r\nUm sistema classifica uma pontuação:\r\n- 90 ou mais: \"excelente\"\r\n- 60 a 89: \"aprovado\"\r\n- abaixo de 60: \"recuperação\"\r\n\r\nUma solução possível:\r\nif pontos >= 90:\r\n    print(\"excelente\")\r\nelif pontos >= 60:\r\n    print(\"aprovado\")\r\nelse:\r\n    print(\"recuperação\")\r\n\r\nA ordem evita que 95 seja classificado apenas como aprovado.\r\n\r\nCASOS DE FRONTEIRA\r\nTeste pelo menos um valor exatamente na mudança de faixa. Se a regra diz >= 60, teste 60. Se diz > 60, teste 60 e 61.\r\n\r\nDEPURAÇÃO\r\nQuando a resposta estiver errada, não altere várias linhas de uma vez. Descubra primeiro qual condição produziu um resultado diferente do esperado.\r\n\r\nRESUMO\r\nResolver problemas condicionais é transformar regras do enunciado em decisões precisas. A clareza das condições e a ordem dos testes são tão importantes quanto a sintaxe.', 8, 1, '2026-12-01 19:54:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `conquistas`
--

CREATE TABLE `conquistas` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text NOT NULL,
  `icone` varchar(255) DEFAULT NULL,
  `criterio` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `conquistas`
--

INSERT INTO `conquistas` (`id`, `nome`, `descricao`, `icone`, `criterio`) VALUES
(1, 'Primeiro Pergaminho', 'Conclua seu primeiro exercício.', 'primeiro-pergaminho.png', 'primeiro_exercicio'),
(2, 'Mente Lógica', 'Conclua todos os exercícios de uma aula.', 'mente-logica.png', 'aula_completa'),
(3, 'Desbravador', 'Conclua uma missão regional.', 'desbravador.png', 'primeira_missao'),
(4, 'Guardião da Lógica', 'Conclua as quatro regiões.', 'guardiao-logica.png', 'todas_regioes');

-- --------------------------------------------------------

--
-- Estrutura para tabela `exercicios`
--

CREATE TABLE `exercicios` (
  `id` int(10) UNSIGNED NOT NULL,
  `aula_id` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `enunciado` text NOT NULL,
  `codigo_inicial` longtext DEFAULT NULL,
  `codigo_solucao` longtext DEFAULT NULL,
  `saida_esperada` text DEFAULT NULL,
  `entrada_teste` text DEFAULT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL,
  `xp` int(10) UNSIGNED DEFAULT 10,
  `ativo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `exercicios`
--

INSERT INTO `exercicios` (`id`, `aula_id`, `titulo`, `enunciado`, `codigo_inicial`, `codigo_solucao`, `saida_esperada`, `entrada_teste`, `ordem`, `xp`, `ativo`) VALUES
(1, 15, 'Minha primeira mensagem', 'Escreva um programa Python que apresente na tela a seguinte mensagem:\r\n\r\nEstou começando a programar!', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'print(\"Estou começando a programar!\")', 'Estou começando a programar!', NULL, 1, 10, 1),
(2, 15, 'Duas mensagens', 'Complete o programa para apresentar duas mensagens, cada uma em uma linha.\r\n\r\nMeu nome é estudante.\r\nEstou aprendendo Python.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'print(\"Meu nome é estudante.\")\r\nprint(\"Estou aprendendo Python.\")', 'Meu nome é estudante.\r\nEstou aprendendo Python.', NULL, 2, 10, 1),
(3, 15, 'Corrigindo o código', 'O código abaixo apresenta um erro de sintaxe. Identifique e corrija o problema para que a mensagem seja exibida corretamente.', 'print(\"Aprender programação é divertido!\"', 'print(\"Aprender programação é divertido!\")', 'Aprender programação é divertido!', NULL, 3, 10, 1),
(4, 16, 'Analisando e corrigindo o código', 'O programa abaixo deveria apresentar três informações, mas contém erros. Corrija o código para que ele apresente exatamente a saída esperada.', 'print(\"Missão iniciada!)\nprint(100\nprint(\"XP\")', 'print(\"Missão iniciada!\")\r\nprint(100)\r\nprint(\"XP\")', 'Missão iniciada!\r\n100\r\nXP', NULL, 1, 10, 1),
(5, 17, 'Atualizando uma variável', 'Uma variável chamada moedas começa com 50. Depois, o jogador ganha mais 30 moedas. Complete o código para atualizar o valor e apresentar a quantidade final.', 'moedas = 50\n\nmoedas = \n\nprint(moedas)', 'moedas = 50\r\n\r\nmoedas = moedas + 30\r\n\r\nprint(moedas)', '80', NULL, 1, 10, 1),
(6, 17, 'Interpretando e completando o código', 'Um personagem começa com 100 pontos de energia. Depois de sofrer um dano, perde 35 pontos. Complete o código para apresentar a energia inicial e a energia restante.', 'energia = 100\n\nprint(energia)\n\nenergia = energia - \n\nprint(energia)', 'energia = 100\r\n\r\nprint(energia)\r\n\r\nenergia = energia - 35\r\n\r\nprint(energia)', '100\r\n65', NULL, 2, 10, 1),
(7, 18, 'Calculando a energia restante', 'Um personagem possui 120 pontos de energia. Ele sofre dois ataques: o primeiro causa 30 pontos de dano e o segundo causa 25. Complete o código para apresentar a energia restante.', '# Organize as informações necessárias\r\n\r\n# Desenvolva a solução do desafio\r\n\r\n# Apresente o resultado', 'energia = 120\r\n\r\nenergia -= 30\r\nenergia -= 25\r\n\r\nprint(energia)', '65', '', 1, 10, 1),
(8, 18, 'Desafio das variáveis', 'Analise a situação: um jogador começa com 20 moedas, recebe o dobro dessa quantidade como recompensa e depois utiliza 15 moedas para comprar um item.\r\n\r\nComplete o código para apresentar a quantidade final de moedas.', '# Organize as informações necessárias\r\n\r\n# Desenvolva a solução do desafio\r\n\r\n# Apresente o resultado', 'moedas = 20\r\n\r\nrecompensa = moedas * 2\r\n\r\nmoedas = moedas - 15\r\n\r\nprint(moedas)', '45', '', 2, 10, 1),
(9, 19, 'Exercícios práticos em Python', 'Um jogo precisa armazenar o preço de um item e informar se ele está disponível. Crie uma variável preco com o valor decimal 49.90 e uma variável disponivel com o valor lógico True. Exiba os valores e seus respectivos tipos utilizando type().', 'preco = \ndisponivel = \n\nprint(preco)\nprint(type(preco))\n\nprint(disponivel)\nprint(type(disponivel))', 'preco = 49.90\r\ndisponivel = True\r\n\r\nprint(preco)\r\nprint(type(preco))\r\n\r\nprint(disponivel)\r\nprint(type(disponivel))', '49.9\r\n<class \'float\'>\r\nTrue\r\n<class \'bool\'>', NULL, 1, 10, 1),
(10, 19, 'Exercícios práticos em Python', 'Um programador criou as variáveis de um personagem, mas cometeu alguns erros nos tipos de dados.\r\n\r\nCorrija o código para que:\r\n\r\n- nome seja um texto;\r\n- nivel seja um número inteiro;\r\n- forca seja um número decimal;\r\n- vivo seja um valor lógico.\r\n\r\nUtilize type() para exibir o tipo de cada variável.', 'nome = Goku\r\nnivel = \"10\"\r\nforca = 85\r\nvivo = \"True\"\r\n\r\nprint(type(nome))\r\nprint(type(nivel))\r\nprint(type(forca))\r\nprint(type(vivo))', 'nome = \"Goku\"\r\nnivel = 10\r\nforca = 85.0\r\nvivo = True\r\n\r\nprint(type(nome))\r\nprint(type(nivel))\r\nprint(type(forca))\r\nprint(type(vivo))', '<class \'str\'>\r\n<class \'int\'>\r\n<class \'float\'>\r\n<class \'bool\'>', '', 2, 10, 1),
(11, 20, 'Exercícios práticos em Python', 'Crie um programa que pergunte o nome do usuário e sua idade. Depois, apresente uma mensagem informando o nome e quantos anos ele terá no próximo ano.', 'nome = input(\"Digite seu nome: \")\r\nidade = \r\n\r\nproxima_idade = \r\n\r\nprint(\"Nome:\", nome)\r\nprint(\"Idade no próximo ano:\", proxima_idade)', 'nome = input(\"Digite seu nome: \")\r\nidade = int(input(\"Digite sua idade: \"))\r\n\r\nproxima_idade = idade + 1\r\n\r\nprint(\"Nome:\", nome)\r\nprint(\"Idade no próximo ano:\", proxima_idade)', 'Digite seu nome: Digite sua idade: Nome: Ana\nIdade no próximo ano: 19', 'Ana\n18', 1, 10, 1),
(12, 20, 'Exercícios práticos em Python', 'Desenvolva uma calculadora simples que receba dois números inteiros e apresente a soma, a subtração e a multiplicação entre eles.', 'numero1 = \nnumero2 = \n\nsoma = \nsubtracao = \nmultiplicacao = \n\nprint(\"Soma:\", soma)\nprint(\"Subtração:\", subtracao)\nprint(\"Multiplicação:\", multiplicacao)', 'numero1 = int(input(\"Primeiro número: \"))\r\nnumero2 = int(input(\"Segundo número: \"))\r\n\r\nsoma = numero1 + numero2\r\nsubtracao = numero1 - numero2\r\nmultiplicacao = numero1 * numero2\r\n\r\nprint(\"Soma:\", soma)\r\nprint(\"Subtração:\", subtracao)\r\nprint(\"Multiplicação:\", multiplicacao)', 'Primeiro número: 10\r\nSegundo número: 5\r\nSoma: 15\r\nSubtração: 5\r\nMultiplicação: 50', NULL, 2, 10, 0),
(13, 20, 'Exercícios práticos em Python', 'Um jogador deseja descobrir sua pontuação após receber uma recompensa.\r\n\r\nDesenvolva um programa que solicite:\r\n\r\n- O nome do jogador;\r\n- Sua pontuação atual;\r\n- A quantidade de pontos extras recebidos.\r\n\r\nO programa deverá calcular a pontuação final e apresentar o nome do jogador, a pontuação anterior, os pontos extras e o resultado final.', 'nome = input(\"Nome do jogador: \")\npontos = \nbonus = \n\npontuacao_final = \n\nprint(\"Jogador:\", nome)\nprint(\"Pontuação anterior:\", pontos)\nprint(\"Pontos extras:\", bonus)\nprint(\"Pontuação final:\", pontuacao_final)', 'nome = input(\"Nome do jogador: \")\r\npontos = int(input(\"Pontuação atual: \"))\r\nbonus = int(input(\"Pontos extras: \"))\r\n\r\npontuacao_final = pontos + bonus\r\n\r\nprint(\"Jogador:\", nome)\r\nprint(\"Pontuação anterior:\", pontos)\r\nprint(\"Pontos extras:\", bonus)\r\nprint(\"Pontuação final:\", pontuacao_final)', 'Nome do jogador: Lucas\r\nPontuação atual: 120\r\nPontos extras: 80\r\nJogador: Lucas\r\nPontuação anterior: 120\r\nPontos extras: 80\r\nPontuação final: 200', NULL, 3, 10, 0),
(46, 37, 'Repetição planejada', 'Exiba a mensagem \"Avançar\" exatamente cinco vezes usando um for e range().', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(5):\n    print(\"Avançar\")', 'Avançar\nAvançar\nAvançar\nAvançar\nAvançar', NULL, 1, 10, 1),
(47, 37, 'Cinco sinais', 'Use um for para exibir cinco linhas contendo \"Sinal 1\" até \"Sinal 5\".', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(1, 6):\n    print(\"Sinal\", i)', 'Sinal 1\nSinal 2\nSinal 3\nSinal 4\nSinal 5', NULL, 2, 12, 1),
(48, 38, 'Contagem da trilha', 'Mostre os valores 0, 1, 2 e 3, cada um em uma linha.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(4):\n    print(i)', '0\n1\n2\n3', NULL, 1, 10, 1),
(49, 38, 'Passos iguais', 'Mostre a palavra \"Passo\" quatro vezes, sem escrever quatro print() separados.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(4):\n    print(\"Passo\")', 'Passo\nPasso\nPasso\nPasso', NULL, 2, 12, 1),
(50, 39, 'Pares da ponte', 'Exiba 2, 4, 6 e 8 usando range() com início, fim e passo.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for n in range(2,10,2):\n    print(n)', '2\n4\n6\n8', NULL, 1, 12, 1),
(51, 39, 'Intervalo marcado', 'Exiba os números de 3 até 7, inclusive.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for n in range(3,8):\n    print(n)', '3\n4\n5\n6\n7', NULL, 2, 12, 1),
(52, 40, 'Sete toques', 'Exiba \"Toque\" sete vezes usando apenas um for.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(7):\n    print(\"Toque\")', 'Toque\nToque\nToque\nToque\nToque\nToque\nToque', NULL, 1, 14, 1),
(53, 40, 'Passos de dois', 'Exiba 0, 2, 4, 6 e 8 usando range().', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for n in range(0,9,2):\n    print(n)', '0\n2\n4\n6\n8', NULL, 2, 14, 1),
(54, 41, 'Contador de passos', 'Conte quantas vezes o laço executa em range(6) e mostre o resultado.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'contador = 0\nfor i in range(6):\n    contador = contador + 1\nprint(contador)', '6', NULL, 1, 16, 1),
(55, 41, 'Contando pares', 'Conte quantos valores pares existem em 0, 2, 4, 6 e 8.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'contador = 0\nfor n in range(0,9,2):\n    contador = contador + 1\nprint(contador)', '5', NULL, 2, 16, 1),
(56, 42, 'Soma curta', 'Calcule a soma de 1 até 5.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'total = 0\nfor n in range(1,6):\n    total = total + n\nprint(total)', '15', NULL, 1, 18, 1),
(57, 42, 'Soma dos pares', 'Calcule a soma de 2, 4, 6 e 8.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'total = 0\nfor n in range(2,10,2):\n    total = total + n\nprint(total)', '20', NULL, 2, 18, 1),
(58, 43, 'Quadro de sinais', 'Use dois fors para imprimir seis vezes a palavra \"X\", formando duas repetições externas e três internas.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for linha in range(2):\n    for coluna in range(3):\n        print(\"X\")', 'X\nX\nX\nX\nX\nX', NULL, 1, 20, 1),
(59, 43, 'Pares de coordenadas', 'Imprima os quatro pares: 0 0 / 0 1 / 1 0 / 1 1.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for i in range(2):\n    for j in range(2):\n        print(i, j)', '0 0\n0 1\n1 0\n1 1', NULL, 2, 20, 1),
(60, 44, 'Desafio da soma', 'Use um acumulador para somar os números de 1 a 10 e exiba o resultado.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'total = 0\nfor n in range(1,11):\n    total = total + n\nprint(total)', '55', NULL, 1, 22, 1),
(61, 44, 'Contagem controlada', 'Conte quantos números múltiplos de 3 existem entre 0 e 12, inclusive.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'contador = 0\nfor n in range(0,13,3):\n    contador = contador + 1\nprint(contador)', '5', NULL, 2, 24, 1),
(62, 45, 'Contagem até 5', 'Crie um programa que use while para imprimir os números de 1 até 5, um por linha.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile x <= 5:\r\n    print(x)\r\n    x = x + 1', '1\r\n2\r\n3\r\n4\r\n5', NULL, 1, 10, 1),
(63, 45, 'Contagem regressiva', 'Crie um programa que use while para imprimir os números de 5 até 1, um por linha.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 5\r\nwhile x >= 1:\r\n    print(x)\r\n    x = x - 1', '5\r\n4\r\n3\r\n2\r\n1', NULL, 2, 10, 1),
(64, 46, 'Somando 1 a 5', 'Use while para calcular a soma dos números de 1 a 5 e mostre apenas o total.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\ntotal = 0\r\nwhile x <= 5:\r\n    total = total + x\r\n    x = x + 1\r\nprint(total)', '15', NULL, 1, 10, 1),
(65, 46, 'Pares até 10', 'Use while para imprimir os números pares de 2 até 10, um por linha.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 2\r\nwhile x <= 10:\r\n    print(x)\r\n    x = x + 2', '2\r\n4\r\n6\r\n8\r\n10', NULL, 2, 10, 1),
(66, 47, 'Contagem com parada', 'Use while para imprimir 1, 2, 3 e 4. A repetição deve terminar quando x chegar a 5.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile x < 5:\r\n    print(x)\r\n    x = x + 1', '1\r\n2\r\n3\r\n4', NULL, 1, 10, 1),
(67, 47, 'Atualizando até zero', 'Comece com x = 5 e use while para imprimir 5, 4, 3, 2 e 1. Atualize x diminuindo 1 a cada repetição.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 5\r\nwhile x > 0:\r\n    print(x)\r\n    x = x - 1', '5\r\n4\r\n3\r\n2\r\n1', NULL, 2, 10, 1),
(68, 48, 'Parada com break', 'Use while para percorrer os números de 1 a 5 e use break quando x for igual a 4. Mostre os números antes da parada.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile x <= 5:\r\n    if x == 4:\r\n        break\r\n    print(x)\r\n    x = x + 1', '1\r\n2\r\n3', NULL, 1, 10, 1),
(69, 48, 'Pulando com continue', 'Use while para imprimir os números de 1 a 5, mas não imprima o número 3. Use continue para pular a repetição em que x for 3.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile x <= 5:\r\n    if x == 3:\r\n        x = x + 1\r\n        continue\r\n    print(x)\r\n    x = x + 1', '1\r\n2\r\n4\r\n5', NULL, 2, 10, 1),
(70, 49, 'Somando até 4', 'Use while e um acumulador para somar os números de 1 a 4 e mostrar o total.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\ntotal = 0\r\nwhile x <= 4:\r\n    total = total + x\r\n    x = x + 1\r\nprint(total)', '10', NULL, 1, 10, 1),
(71, 49, 'Contador de passos', 'Comece com passos = 0 e use while para imprimir os valores de 1 a 3. Mostre cada valor em uma linha.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'passos = 1\r\nwhile passos <= 3:\r\n    print(passos)\r\n    passos = passos + 1', '1\r\n2\r\n3', NULL, 2, 10, 1),
(72, 50, 'Soma dos pares', 'Use while para somar os números pares de 2 até 8 e mostre o total.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 2\r\ntotal = 0\r\nwhile x <= 8:\r\n    total = total + x\r\n    x = x + 2\r\nprint(total)', '20', NULL, 1, 10, 1),
(73, 50, 'Escolha da estrutura', 'Use for para imprimir os números de 1 a 4, um por linha. O objetivo é praticar a escolha de for quando a quantidade é conhecida.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'for x in range(1, 5):\r\n    print(x)', '1\r\n2\r\n3\r\n4', NULL, 2, 10, 1),
(74, 51, 'While com condição', 'Comece com x = 2 e use while para imprimir 2, 4, 6 e 8.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 2\r\nwhile x <= 8:\r\n    print(x)\r\n    x = x + 2', '2\r\n4\r\n6\r\n8', NULL, 1, 10, 1),
(75, 51, 'Parada com valor', 'Comece com x = 1 e use while. Quando x chegar a 4, use break. Imprima apenas 1, 2 e 3.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile True:\r\n    if x == 4:\r\n        break\r\n    print(x)\r\n    x = x + 1', '1\r\n2\r\n3', NULL, 2, 10, 1),
(76, 52, 'Acumulador com while', 'Use while para somar os números de 1 a 6 e mostre somente o resultado.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\ntotal = 0\r\nwhile x <= 6:\r\n    total = total + x\r\n    x = x + 1\r\nprint(total)', '21', NULL, 1, 10, 1),
(77, 52, 'Filtrando valores', 'Use while para percorrer de 1 a 6 e imprimir apenas os números pares. Use continue para pular os ímpares.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'x = 1\r\nwhile x <= 6:\r\n    if x % 2 != 0:\r\n        x = x + 1\r\n        continue\r\n    print(x)\r\n    x = x + 1', '2\r\n4\r\n6', NULL, 2, 10, 1),
(126, 53, 'Sinal do portão', 'Leia uma idade e mostre `Entrada liberada` somente se a idade for maior ou igual a 18. Se for menor, não mostre nada.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\nif idade >= 18:\r\n    print(\"Entrada liberada\")', 'Entrada liberada', '20', 1, 10, 1),
(127, 53, 'Alerta de temperatura', 'Leia uma temperatura inteira e mostre `Alerta` somente quando ela for maior que 30.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'temperatura = int(input())\r\nif temperatura > 30:\r\n    print(\"Alerta\")', 'Alerta', '31', 2, 12, 1),
(128, 54, 'Comparador do mapa', 'Leia dois números inteiros e mostre `iguais` se eles forem iguais.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'a = int(input())\r\nb = int(input())\r\nif a == b:\r\n    print(\"iguais\")', 'iguais', '7\r\n7', 1, 12, 1),
(129, 54, 'Limite seguro', 'Leia um número e mostre `seguro` quando ele for menor ou igual a 50.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'valor = int(input())\r\nif valor <= 50:\r\n    print(\"seguro\")', 'seguro', '50', 2, 12, 1),
(130, 55, 'Permissão simples', 'Leia uma senha numérica. Mostre `Acesso` somente se ela for igual a 4321.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'senha = int(input())\r\nif senha == 4321:\r\n    print(\"Acesso\")', 'Acesso', '4321', 1, 14, 1),
(131, 55, 'Estoque baixo', 'Leia a quantidade de itens. Mostre `Repor` se a quantidade for menor que 5.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'quantidade = int(input())\r\nif quantidade < 5:\r\n    print(\"Repor\")', 'Repor', '3', 2, 14, 1),
(132, 56, 'Travessia segura', 'Leia a idade e mostre `permitido` se for maior ou igual a 18; caso contrário, mostre `negado`.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\nif idade >= 18:\r\n    print(\"permitido\")\r\nelse:\r\n    print(\"negado\")', 'permitido\r\nnegado', '20\r\n15', 1, 15, 1),
(133, 56, 'Resultado da missão', 'Leia uma pontuação. Se for maior ou igual a 60, mostre `passou`; caso contrário, mostre `tentativa novamente`.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'pontos = int(input())\r\nif pontos >= 60:\r\n    print(\"passou\")\r\nelse:\r\n    print(\"tentativa novamente\")', 'passou\r\ntentativa novamente', '75\r\n40', 2, 15, 1),
(134, 57, 'Faixa de energia', 'Leia uma quantidade de energia. Mostre `alta` para 80 ou mais, `media` para 50 a 79 e `baixa` abaixo de 50.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'energia = int(input())\r\nif energia >= 80:\r\n    print(\"alta\")\r\nelif energia >= 50:\r\n    print(\"media\")\r\nelse:\r\n    print(\"baixa\")', 'alta\r\nmedia\r\nbaixa', '90\r\n65\r\n20', 1, 18, 1),
(135, 57, 'Classificador de idade', 'Leia uma idade. Mostre `crianca` para menos de 13, `adolescente` para 13 a 17 e `adulto` para 18 ou mais.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\nif idade >= 18:\r\n    print(\"adulto\")\r\nelif idade >= 13:\r\n    print(\"adolescente\")\r\nelse:\r\n    print(\"crianca\")', 'adulto\r\nadolescente\r\ncrianca', '18\r\n15\r\n10', 2, 18, 1),
(136, 58, 'Portão duplo', 'Leia idade e ingresso (1 para sim, 0 para não). Mostre `liberado` somente se idade >= 18 E ingresso == 1.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\ningresso = int(input())\r\nif idade >= 18 and ingresso == 1:\r\n    print(\"liberado\")', 'liberado', '20\r\n1', 1, 20, 1),
(137, 58, 'Alarme do vale', 'Leia chuva e vento (1 para sim, 0 para não). Mostre `alarme` se houver chuva OU vento.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'chuva = int(input())\r\nvento = int(input())\r\nif chuva == 1 or vento == 1:\r\n    print(\"alarme\")', 'alarme', '0\r\n1', 2, 20, 1),
(138, 59, 'Entrada em duas etapas', 'Leia idade e ingresso. Se idade >= 18, verifique ingresso: com 1 mostre `entra`, com 0 mostre `sem ingresso`. Para idade menor que 18, mostre `idade insuficiente`.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\ningresso = int(input())\r\nif idade >= 18:\r\n    if ingresso == 1:\r\n        print(\"entra\")\r\n    else:\r\n        print(\"sem ingresso\")\r\nelse:\r\n    print(\"idade insuficiente\")', 'entra\r\nsem ingresso\r\nidade insuficiente', '20\r\n1\r\n20\r\n0\r\n16\r\n1', 1, 22, 1),
(139, 59, 'Desconto condicionado', 'Leia idade e cupom (1 para sim, 0 para não). Se idade >= 60, verifique o cupom: com cupom mostre `desconto maior`, sem cupom `desconto idade`. Abaixo de 60, mostre `sem desconto`.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\ncupom = int(input())\r\nif idade >= 60:\r\n    if cupom == 1:\r\n        print(\"desconto maior\")\r\n    else:\r\n        print(\"desconto idade\")\r\nelse:\r\n    print(\"sem desconto\")', 'desconto maior\r\ndesconto idade\r\nsem desconto', '65\r\n1\r\n65\r\n0\r\n40\r\n1', 2, 22, 1),
(140, 60, 'Classificador de acesso', 'Leia idade e pontuação. Classifique: `bloqueado` se idade < 13; entre 13 e 17, `aprovado` se pontuação >= 70 e `treino` caso contrário; com 18 ou mais, `adulto aprovado` se pontuação >= 60 e `adulto treino` caso contrário.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\npontos = int(input())\r\nif idade < 13:\r\n    print(\"bloqueado\")\r\nelif idade < 18:\r\n    if pontos >= 70:\r\n        print(\"aprovado\")\r\n    else:\r\n        print(\"treino\")\r\nelse:\r\n    if pontos >= 60:\r\n        print(\"adulto aprovado\")\r\n    else:\r\n        print(\"adulto treino\")', 'bloqueado\r\naprovado\r\ntreino\r\nadulto aprovado\r\nadulto treino', '12\r\n90\r\n15\r\n70\r\n15\r\n69\r\n20\r\n60\r\n20\r\n59', 1, 28, 1),
(141, 60, 'Verificador do caminho', 'Leia tres valores: idade, ingresso (1/0) e pontuação. Mostre `entrada especial` se idade >= 18, ingresso == 1 e pontuação >= 80. Se idade >= 18 e ingresso == 1 mas a pontuação for menor, mostre `entrada comum`. Em qualquer outro caso, mostre `entrada negada`.', '# Organize as informações necessárias\n\n# Desenvolva a solução do desafio\n\n# Apresente o resultado', 'idade = int(input())\r\ningresso = int(input())\r\npontos = int(input())\r\nif idade >= 18 and ingresso == 1:\r\n    if pontos >= 80:\r\n        print(\"entrada especial\")\r\n    else:\r\n        print(\"entrada comum\")\r\nelse:\r\n    print(\"entrada negada\")', 'entrada especial\r\nentrada comum\r\nentrada negada', '20\r\n1\r\n90\r\n20\r\n1\r\n70\r\n17\r\n1\r\n100', 2, 28, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `missoes`
--

CREATE TABLE `missoes` (
  `id` int(10) UNSIGNED NOT NULL,
  `regiao_id` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descricao` text NOT NULL,
  `enunciado` longtext DEFAULT NULL,
  `codigo_inicial` longtext DEFAULT NULL,
  `codigo_solucao` longtext DEFAULT NULL,
  `saida_esperada` text DEFAULT NULL,
  `entrada_teste` text DEFAULT NULL,
  `xp` int(10) UNSIGNED DEFAULT 50,
  `ativa` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `missoes`
--

INSERT INTO `missoes` (`id`, `regiao_id`, `titulo`, `descricao`, `enunciado`, `codigo_inicial`, `codigo_solucao`, `saida_esperada`, `entrada_teste`, `xp`, `ativa`) VALUES
(1, 1, 'Sistema de Pontuação', 'Desenvolva um sistema de pontuação que receba os dados de um jogador, calcule suas recompensas e apresente seu desempenho.', 'História da missão\r\n\r\nVocê foi contratado para desenvolver um sistema de pontuação para o PIXEL QUEST. O sistema deverá receber os dados de um jogador, calcular sua pontuação total e mostrar seu relatório de desempenho.\r\n\r\nObjetivo\r\n\r\nDesenvolver um programa em Python que:\r\n1. Pergunte o nome do jogador.\r\n2. Receba a quantidade de moedas coletadas.\r\n3. Receba a quantidade de inimigos derrotados.\r\n4. Calcule os pontos obtidos pelas moedas (cada moeda vale 10 pontos).\r\n5. Calcule os pontos obtidos pelos inimigos (cada inimigo vale 50 pontos).\r\n6. Some os pontos e apresente o relatório final.\r\n\r\nRegras da missão\r\n- Cada moeda vale 10 pontos.\r\n- Cada inimigo derrotado vale 50 pontos.\r\n- A pontuação final deve ser calculada pelo programa.\r\n- Os dados numéricos devem ser recebidos e convertidos corretamente.', '# Analise o objetivo da missão\n\n# Desenvolva sua solução utilizando os conceitos estudados\n\n# Apresente os resultados solicitados', 'nome = input(\"Nome do jogador: \")\r\n\r\nmoedas = int(input(\"Moedas coletadas: \"))\r\n\r\ninimigos = int(input(\"Inimigos derrotados: \"))\r\n\r\npontos_moedas = moedas * 10\r\n\r\npontos_inimigos = inimigos * 50\r\n\r\npontuacao_final = pontos_moedas + pontos_inimigos\r\n\r\nprint(\"===== RELATÓRIO DO JOGADOR =====\")\r\nprint(\"Jogador:\", nome)\r\nprint(\"Moedas coletadas:\", moedas)\r\nprint(\"Inimigos derrotados:\", inimigos)\r\nprint(\"Pontos das moedas:\", pontos_moedas)\r\nprint(\"Pontos dos inimigos:\", pontos_inimigos)\r\nprint(\"Pontuação final:\", pontuacao_final)\r\nprint(\"================================\")', 'Nome do jogador: Moedas coletadas: Inimigos derrotados: ===== RELATÓRIO DO JOGADOR =====\nJogador: Lucas\nMoedas coletadas: 10\nInimigos derrotados: 4\nPontos das moedas: 100\nPontos dos inimigos: 200\nPontuação final: 300\n================================', 'Lucas\n10\n4', 50, 1),
(3, 3, 'A Torre das Montanhas', 'Use os conhecimentos de repetição para construir uma torre de treinamento com níveis, calcular pontuações e contar estruturas repetidas.', 'O guardião das Montanhas precisa reconstruir uma torre com 4 níveis.\n\nPara cada nível de 1 a 4:\n- mostre a linha \"Nivel N\", substituindo N pelo número do nível;\n- depois mostre N símbolos \"#\" na mesma linha, separados por espaço.\n\nAo final, mostre:\n\"Total de blocos: 10\"\n\nA quantidade total de blocos deve ser calculada por um acumulador, e não digitada diretamente no programa.\n\nUse for, range() e um acumulador. Não use listas, while ou conceitos que ainda não foram ensinados.', '# Analise o objetivo da missão\n\n# Desenvolva sua solução utilizando os conceitos estudados\n\n# Apresente os resultados solicitados', 'total = 0\n\nfor nivel in range(1, 5):\n    print(\"Nivel\", nivel)\n    for bloco in range(nivel):\n        print(\"#\", end=\" \")\n        total = total + 1\n    print()\n\nprint(\"Total de blocos:\", total)', 'Nivel 1\n# \nNivel 2\n# # \nNivel 3\n# # # \nNivel 4\n# # # # \nTotal de blocos: 10', NULL, 100, 1),
(4, 4, 'A Câmara do Cristal Infinito', 'O guardião da caverna precisa de um programa que percorra os níveis da câmara, acumule os pontos encontrados e encerre a exploração quando atingir o limite.', 'Crie um programa que comece com nivel = 1 e total = 0. Enquanto nivel for menor ou igual a 5, mostre o nível atual, some nivel ao total e avance para o próximo nível. Ao final, mostre o total. Se total atingir 10, a exploração deve ser encerrada usando break.', '# Analise o objetivo da missão\n\n# Desenvolva sua solução utilizando os conceitos estudados\n\n# Apresente os resultados solicitados', 'nivel = 1\r\ntotal = 0\r\n\r\nwhile nivel <= 5:\r\n    print(\"Nivel\", nivel)\r\n    total = total + nivel\r\n    if total >= 10:\r\n        break\r\n    nivel = nivel + 1\r\n\r\nprint(\"Total:\", total)', 'Nivel 1\r\nNivel 2\r\nNivel 3\r\nNivel 4\r\nTotal: 10', NULL, 50, 1),
(12, 2, 'O Cofre das Decisões', 'Recupere o cofre do Vale usando todas as estruturas condicionais estudadas.', 'O Guardiao encontrou um cofre com tres dados: idade do aventureiro, codigo de acesso e pontuacao da prova. Seu programa deve decidir a mensagem final. Regras: se a idade for menor que 13, mostre \'acesso negado\'. Para idade de 13 a 17, o codigo deve ser 2468 e a pontuacao deve ser pelo menos 70 para mostrar \'acesso juvenil\'; caso contrario, mostre \'treinamento\'. Para idade 18 ou mais, se o codigo for 2468 e a pontuacao for pelo menos 60, mostre \'acesso adulto\'; se o codigo estiver correto mas a pontuacao for menor, mostre \'prova insuficiente\'; em qualquer outro caso, mostre \'codigo incorreto\'. Use comparacoes, if/elif/else, operadores logicos e pelo menos uma decisao aninhada.', '# Analise o objetivo da missão\n\n# Desenvolva sua solução utilizando os conceitos estudados\n\n# Apresente os resultados solicitados', 'idade = int(input())\r\ncodigo = int(input())\r\npontos = int(input())\r\nif idade < 13:\r\n    print(\"acesso negado\")\r\nelif idade < 18:\r\n    if codigo == 2468 and pontos >= 70:\r\n        print(\"acesso juvenil\")\r\n    else:\r\n        print(\"treinamento\")\r\nelse:\r\n    if codigo == 2468:\r\n        if pontos >= 60:\r\n            print(\"acesso adulto\")\r\n        else:\r\n            print(\"prova insuficiente\")\r\n    else:\r\n        print(\"codigo incorreto\")', 'acesso negado\r\nacesso juvenil\r\ntreinamento\r\nacesso adulto\r\nprova insuficiente\r\ncodigo incorreto', '12\r\n9999\r\n100\r\n15\r\n2468\r\n70\r\n15\r\n2468\r\n69\r\n20\r\n2468\r\n80\r\n20\r\n2468\r\n50\r\n20\r\n9999\r\n90', 60, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `progresso`
--

CREATE TABLE `progresso` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `exercicio_id` int(10) UNSIGNED DEFAULT NULL,
  `missao_id` int(10) UNSIGNED DEFAULT NULL,
  `regiao_id` int(10) UNSIGNED DEFAULT NULL,
  `concluido` tinyint(1) DEFAULT 0,
  `tentativas` int(10) UNSIGNED DEFAULT 0,
  `xp_concedido` int(10) UNSIGNED DEFAULT 0,
  `concluido_em` datetime DEFAULT NULL,
  `atualizado_em` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `progresso`
--

INSERT INTO `progresso` (`id`, `usuario_id`, `exercicio_id`, `missao_id`, `regiao_id`, `concluido`, `tentativas`, `xp_concedido`, `concluido_em`, `atualizado_em`) VALUES
(1, 2, NULL, 1, NULL, 1, 1, 50, '2026-12-01 15:30:45', '2026-12-01 18:30:45'),
(2, 2, 46, NULL, NULL, 1, 1, 10, '2026-12-03 14:54:02', '2026-12-03 17:54:02'),
(3, 2, 52, NULL, NULL, 1, 5, 14, '2026-12-03 15:34:44', '2026-12-03 18:34:44'),
(7, 3, 1, NULL, NULL, 1, 1, 10, '2026-12-03 15:41:56', '2026-12-03 18:41:56'),
(8, 3, 2, NULL, NULL, 1, 1, 10, '2026-12-03 15:42:45', '2026-12-03 18:42:45'),
(9, 3, 3, NULL, NULL, 1, 1, 10, '2026-12-03 16:13:36', '2026-12-03 19:13:36'),
(10, 3, 4, NULL, NULL, 1, 1, 10, '2026-12-03 16:15:10', '2026-12-03 19:15:10'),
(11, 3, 7, NULL, NULL, 1, 2, 10, '2026-12-03 16:26:41', '2026-12-03 19:26:41'),
(12, 3, 5, NULL, NULL, 1, 2, 10, '2026-12-03 16:24:20', '2026-12-03 19:24:20'),
(13, 3, 6, NULL, NULL, 1, 1, 10, '2026-12-03 16:24:39', '2026-12-03 19:24:39'),
(14, 3, 8, NULL, NULL, 1, 7, 10, '2026-12-03 16:49:07', '2026-12-03 19:49:07'),
(19, 3, 10, NULL, NULL, 1, 2, 10, '2026-12-03 16:33:50', '2026-12-03 19:33:50'),
(20, 3, 9, NULL, NULL, 1, 1, 10, '2026-12-03 16:34:36', '2026-12-03 19:34:36'),
(22, 3, 11, NULL, NULL, 1, 2, 10, '2026-12-03 16:52:36', '2026-12-03 19:52:36'),
(23, 3, NULL, 1, NULL, 1, 4, 50, '2026-12-03 16:55:59', '2026-12-03 19:55:59');

-- --------------------------------------------------------

--
-- Estrutura para tabela `progresso_questoes`
--

CREATE TABLE `progresso_questoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `questao_id` int(10) UNSIGNED NOT NULL,
  `xp_concedido` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `concluido_em` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `progresso_questoes`
--

INSERT INTO `progresso_questoes` (`id`, `usuario_id`, `questao_id`, `xp_concedido`, `concluido_em`) VALUES
(1, 2, 1, 5, '2026-12-03 14:30:50'),
(2, 2, 3, 5, '2026-12-03 14:32:53'),
(3, 2, 11, 5, '2026-12-03 14:34:31'),
(4, 2, 6, 5, '2026-12-03 14:35:41'),
(5, 2, 7, 5, '2026-12-03 14:35:47'),
(6, 2, 8, 5, '2026-12-03 14:36:02'),
(7, 2, 9, 5, '2026-12-03 14:36:09'),
(8, 2, 10, 5, '2026-12-03 14:36:18'),
(9, 2, 118, 5, '2026-12-03 15:32:12'),
(10, 3, 1, 5, '2026-12-03 15:39:11'),
(11, 3, 2, 5, '2026-12-03 15:39:15'),
(12, 3, 3, 5, '2026-12-03 15:39:19'),
(13, 3, 4, 5, '2026-12-03 15:39:24'),
(14, 3, 5, 5, '2026-12-03 15:39:28'),
(15, 3, 6, 5, '2026-12-03 15:39:51'),
(16, 3, 7, 5, '2026-12-03 15:39:57'),
(17, 3, 8, 5, '2026-12-03 15:40:04'),
(18, 3, 9, 5, '2026-12-03 15:40:08'),
(19, 3, 10, 5, '2026-12-03 15:40:16'),
(20, 3, 11, 5, '2026-12-03 15:40:30'),
(21, 3, 12, 5, '2026-12-03 15:40:45'),
(22, 3, 13, 5, '2026-12-03 15:40:58'),
(23, 3, 14, 5, '2026-12-03 15:41:11'),
(24, 3, 15, 5, '2026-12-03 15:41:26'),
(25, 3, 16, 5, '2026-12-03 16:14:51'),
(26, 3, 17, 5, '2026-12-03 16:23:21'),
(27, 3, 18, 5, '2026-12-03 16:32:50');

-- --------------------------------------------------------

--
-- Estrutura para tabela `questoes`
--

CREATE TABLE `questoes` (
  `id` int(10) UNSIGNED NOT NULL,
  `aula_id` int(10) UNSIGNED NOT NULL,
  `enunciado` text NOT NULL,
  `alternativa_a` varchar(500) NOT NULL,
  `alternativa_b` varchar(500) NOT NULL,
  `alternativa_c` varchar(500) NOT NULL,
  `alternativa_d` varchar(500) NOT NULL,
  `resposta_correta` char(1) NOT NULL,
  `explicacao` text NOT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL,
  `ativa` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `questoes`
--

INSERT INTO `questoes` (`id`, `aula_id`, `enunciado`, `alternativa_a`, `alternativa_b`, `alternativa_c`, `alternativa_d`, `resposta_correta`, `explicacao`, `ordem`, `ativa`) VALUES
(1, 9, 'O que é um programa de computador?', 'Um equipamento utilizado para acessar a internet.', 'Um conjunto organizado de instruções que orienta o computador a realizar tarefas.', 'Uma peça responsável por armazenar energia.', 'Um tipo de linguagem utilizado somente em jogos.', 'B', 'Um programa é formado por instruções organizadas que orientam o computador a executar determinadas tarefas.', 1, 1),
(2, 9, 'O que significa programar?', 'Montar fisicamente um computador.', 'Utilizar somente aplicativos prontos.', 'Criar e organizar instruções para que um computador realize tarefas.', 'Navegar pela internet.', 'C', 'Programar consiste em desenvolver instruções que permitem ao computador executar tarefas e resolver problemas.', 2, 1),
(3, 9, 'Qual das alternativas apresenta uma das etapas do trabalho de um programador?', 'Identificar problemas, planejar soluções e testar programas.', 'Apenas ligar e desligar computadores.', 'Fabricar todas as peças dos dispositivos.', 'Utilizar somente programas desenvolvidos por outras pessoas.', 'A', 'O desenvolvedor participa de diferentes etapas, incluindo identificação de problemas, planejamento, desenvolvimento, testes e manutenção.', 3, 1),
(4, 9, 'Em qual das áreas abaixo a programação pode ser utilizada?', 'Somente em empresas de informática.', 'Apenas na fabricação de computadores.', 'Exclusivamente em jogos eletrônicos.', 'Saúde, educação, transporte e entretenimento.', 'D', 'A programação está presente em diversas áreas, contribuindo para desenvolver sistemas e facilitar diferentes atividades.', 4, 1),
(5, 9, 'Qual das alternativas apresenta uma linguagem de programação que será utilizada no PIXEL QUEST?', 'Google Chrome.', 'Windows Explorer.', 'Python.', 'Teclado.', 'C', 'Python é uma linguagem de programação utilizada em diferentes aplicações e será nossa principal ferramenta para aprender a desenvolver programas.', 5, 1),
(6, 10, 'O que significa pensar logicamente?', 'Decorar informações sem compreendê-las.', 'Analisar situações e utilizar o raciocínio para encontrar soluções.', 'Realizar tarefas sem planejamento.', 'Utilizar apenas cálculos matemáticos.', 'B', 'Pensar logicamente significa analisar uma situação, organizar as informações disponíveis e utilizar o raciocínio para encontrar uma solução. Não se trata de decorar respostas, mas de compreender o problema e pensar em como resolvê-lo.', 1, 1),
(7, 10, 'Qual é a importância do raciocínio lógico na programação?', 'Substituir todas as linguagens de programação.', 'Fazer o computador funcionar sem instruções.', 'Ajudar a organizar soluções antes de escrever o código.', 'Evitar que o programador precise analisar problemas.', 'C', 'O raciocínio lógico ajuda o programador a compreender um problema e planejar uma solução antes de escrever o código. Dessa forma, as instruções ficam mais organizadas e fazem sentido para o computador.', 2, 1),
(8, 10, 'Observe a sequência: 5, 10, 15, 20, 25...\r\nQual é o próximo número?', '26', '28', '35', '30', 'D', 'A sequência aumenta de 5 em 5:\r\n- 5 + 5 = 10\r\n- 10 + 5 = 15\r\n- 15 + 5 = 20\r\n- 20 + 5 = 25\r\n- 25 + 5 = 30\r\nPortanto, o próximo número é 30. A lógica está em identificar o padrão de repetição.', 3, 1),
(9, 10, 'Qual alternativa apresenta uma estratégia para desenvolver o raciocínio lógico?', 'Identificar padrões e organizar informações.', 'Ignorar informações importantes.', 'Resolver problemas sem compreender o enunciado.', 'Fazer tudo aleatoriamente.', 'A', 'Identificar padrões e organizar informações são estratégias importantes para desenvolver o raciocínio lógico. Elas ajudam a reconhecer regras, comparar informações e encontrar soluções de maneira organizada.', 4, 1),
(10, 10, 'Quais são as três etapas apresentadas para resolver um problema?', 'Programar, apagar e reiniciar.', 'Decorar, copiar e executar.', 'Entender, planejar e verificar.', 'Observar, ignorar e finalizar.', 'C', 'Para resolver um problema, devemos primeiro entender o que precisa ser feito, depois planejar as ações necessárias e, por último, verificar se a solução funcionou.\r\n\r\nEssas etapas ajudam a evitar decisões precipitadas e permitem avaliar se o resultado foi alcançado.', 5, 1),
(11, 11, 'O que são algoritmos? \r\n\r\nUm aluno precisa desenvolver um programa para calcular a média de três notas. Antes de começar a escrever o código, ele organiza as etapas necessárias:\r\n\r\n1. Receber as três notas.\r\n2. Somar os valores.\r\n3. Dividir o resultado por três.\r\n4. Apresentar a média.\r\n\r\nCom base nessa situação, qual alternativa explica corretamente o conceito de algoritmo?', 'É uma linguagem de programação utilizada para criar cálculos.', 'É uma sequência organizada de instruções para resolver um problema.', 'É um conjunto de peças responsáveis pelo funcionamento do computador.', 'É o resultado apresentado depois da execução de um programa.', 'B', 'O aluno organizou uma sequência de instruções para resolver um problema. Essa sequência é um algoritmo. Ele representa o planejamento da solução, independentemente da linguagem de programação utilizada.', 1, 1),
(12, 12, 'Uma pessoa deseja enviar um documento por e-mail. Para isso, precisa realizar algumas ações:\r\n\r\n1. Abrir o serviço de e-mail.\r\n2. Escolher o destinatário.\r\n3. Anexar o documento.\r\n4. Enviar a mensagem.\r\n\r\nPor que essa sequência representa uma organização lógica de instruções?', 'Porque as ações foram colocadas em qualquer ordem.', 'Porque todas as ações precisam acontecer simultaneamente.', 'Porque as etapas estão organizadas de maneira coerente para alcançar o objetivo.', 'Porque o envio da mensagem deve acontecer antes de todas as outras ações.', 'C', 'Uma sequência lógica organiza as instruções de acordo com a necessidade de cada etapa. Nesse exemplo, primeiro é necessário acessar o e-mail, definir o destinatário e anexar o documento para, então, enviar a mensagem.', 1, 1),
(13, 13, 'Identificando um erro em um algoritmo\r\n\r\nUm aluno criou um algoritmo para preparar uma vitamina:\r\n\r\n1. Colocar as frutas no liquidificador.\r\n2. Ligar o liquidificador.\r\n3. Adicionar o leite.\r\n4. Servir a vitamina.\r\n\r\nAo analisar a sequência, ele percebeu que o leite deveria ser adicionado antes de ligar o liquidificador.\r\n\r\nQual é a melhor maneira de corrigir esse algoritmo?', 'Excluir todas as instruções e começar novamente.', 'Manter a sequência, pois a ordem não interfere no resultado.', 'Reorganizar as instruções, adicionando o leite antes de ligar o liquidificador.', 'Servir a vitamina antes de utilizar o liquidificador.', 'C', 'O problema está na ordem das instruções. Para corrigir o algoritmo, basta reorganizar as etapas, colocando o leite antes de ligar o liquidificador. Depois da alteração, devemos verificar se a sequência está correta.', 1, 1),
(14, 14, 'Conhecendo as linguagens de programação\r\n\r\nUm estudante deseja começar a aprender programação e descobre que existem diversas linguagens, como Python, JavaScript, PHP e Java.\r\n\r\nConsiderando o conteúdo estudado, qual alternativa descreve corretamente as linguagens de programação e a escolha do Python para iniciantes?', 'São ferramentas utilizadas apenas para criar jogos e animações.', 'São formas de escrever instruções para computadores, e Python é conhecida por sua sintaxe legível e acessível.', 'Todas as linguagens possuem exatamente os mesmos comandos e funcionam da mesma maneira.', 'Python é um componente físico responsável pelo funcionamento do computador.', 'B', 'As linguagens de programação permitem escrever instruções para criar programas e resolver problemas. Python é uma boa opção para iniciantes porque possui uma sintaxe clara e relativamente fácil de compreender.', 1, 1),
(15, 15, 'Um estudante escreveu o seguinte código Python:\r\n\r\nprint(\"Estou aprendendo Python!\")\r\nprint(\"Meu primeiro programa\")\r\n\r\nAo executar o código, qual será o resultado apresentado?', 'Apenas a mensagem Estou aprendendo Python!.', 'As duas mensagens serão apresentadas, cada uma em uma linha.', 'O programa apresentará um erro porque existem dois comandos print().', 'As mensagens serão apresentadas juntas, sem separação.', 'B', 'Cada comando print() apresenta uma informação na tela e, por padrão, termina com uma quebra de linha. Como existem dois comandos, as duas mensagens serão exibidas separadamente.', 1, 1),
(16, 16, 'Observe o código Python:\r\n\r\nprint(\"Resultado:\")\r\nprint(10 + 5)\r\nprint(\"15\")\r\nprint(20)\r\n\r\nQual será exatamente a saída apresentada pelo programa?', 'Resultado:\r\n15\r\n15\r\n20', 'Resultado:\r\n10 + 5\r\n15\r\n20', 'Resultado: 15 15 20', 'Resultado:\r\n10\r\n5\r\n15\r\n20', 'A', 'O primeiro print() apresenta o texto Resultado:. O segundo realiza a soma de 10 + 5 e exibe 15. O terceiro apresenta o texto \"15\", que também aparece como 15 na tela. O último apresenta o número 20. Cada comando gera uma nova linha.', 1, 1),
(17, 17, 'Observe o código: \r\n\r\nvida = 100\r\nprint(vida)\r\n\r\nvida = 75\r\nprint(vida)\r\n\r\nvida = vida - 25\r\nprint(vida)\r\n\r\nQual será a saída apresentada pelo programa?', '100\r\n100\r\n100', '100\r\n75\r\n50', '100\r\n75\r\n75', '75\r\n75\r\n50', 'B', 'Inicialmente, vida recebe 100. Depois, seu valor é substituído por 75. Na última operação, o programa utiliza o valor atual da variável e subtrai 25: 75 - 25 = 50. Portanto, a saída será 100, 75 e 50.', 1, 1),
(18, 19, 'Observe o código abaixo:\r\n\r\nnome = \"25\"\r\nidade = 25\r\naltura = 1.75\r\njogador_ativo = True\r\n\r\nprint(type(nome))\r\nprint(type(idade))\r\nprint(type(altura))\r\nprint(type(jogador_ativo))\r\n\r\nQual alternativa apresenta corretamente os tipos das quatro variáveis, na ordem em que aparecem?', 'str, int, float, bool', 'int, str, float, bool', 'str, float, int, bool', 'str, int, bool, float', 'A', 'nome = \"25\" é str, porque está entre aspas. Mesmo contendo números, é um texto.\r\nidade = 25 é int, porque é um número inteiro.\r\naltura = 1.75 é float, porque possui casas decimais.\r\njogador_ativo = True é bool, porque representa verdadeiro ou falso.', 1, 1),
(99, 37, 'Considere o trecho: print(\"A\") / print(\"A\") / print(\"A\") / print(\"A\"). Qual característica permite perceber uma oportunidade de usar repetição?', 'Os comandos possuem exatamente a mesma ação.', 'Os comandos possuem quatro variáveis diferentes.', 'O programa usa comparação.', 'O programa recebe dados do usuário.', 'A', 'A mesma ação aparece várias vezes, indicando um padrão que pode ser representado por uma repetição.', 1, 1),
(100, 37, 'Por que usar uma estrutura de repetição pode ser melhor do que escrever o mesmo comando muitas vezes?', 'Porque reduz a quantidade de código repetido e permite definir um padrão de execução.', 'Porque faz o Python ignorar a indentação.', 'Porque transforma qualquer programa em uma função.', 'Porque impede que variáveis sejam alteradas.', 'A', 'Uma repetição permite descrever uma regra uma vez e executá-la várias vezes, reduzindo código repetido.', 2, 1),
(101, 37, 'Se um problema pede para mostrar os números de 1 a 100, qual é o principal risco de escrever cada print() manualmente?', 'O programa não poderá executar nenhum print().', 'A quantidade de código e a chance de cometer erros aumentam.', 'O Python sempre transforma números em textos.', 'O programa será obrigado a usar if.', 'B', 'Escrever manualmente muitas instruções aumenta o tamanho do código e a possibilidade de esquecer ou repetir algum valor.', 3, 1),
(102, 37, 'Um programa precisa exibir a palavra \"Alerta\" 50 vezes. Qual abordagem é mais adequada para esse tipo de problema?', 'Escrever 50 comandos print() diferentes.', 'Usar uma estrutura de repetição que execute o print() várias vezes.', 'Apagar o print() e deixar o programa vazio.', 'Criar 50 variáveis diferentes.', 'B', 'O padrão é o mesmo: executar a mesma instrução muitas vezes. Um laço é adequado para representar essa repetição.', 4, 1),
(103, 37, 'Uma tarefa possui 20 passos e cada passo precisa exibir exatamente a mesma mensagem. Qual solução demonstra melhor pensamento algorítmico?', 'Copiar a mensagem 20 vezes sem procurar um padrão.', 'Procurar uma forma de representar a repetição e executar a mensagem pelo número necessário de vezes.', 'Trocar todas as mensagens por comentários.', 'Executar somente o primeiro passo.', 'B', 'O objetivo é reconhecer o padrão e representá-lo de maneira que a quantidade de repetições possa ser controlada.', 5, 1),
(104, 38, 'No código for i in range(3): print(i), o que acontece?', 'O print() executa três vezes, usando os valores produzidos pelo range().', 'O print() executa uma vez e imprime 3.', 'O código imprime apenas 1 e 2.', 'O código não executa porque for não aceita range().', 'A', 'range(3) produz 0, 1 e 2, então o corpo do for executa três vezes.', 1, 1),
(105, 38, 'No trecho for i in range(4): print(i), quais valores i recebe?', '1, 2, 3, 4', '0, 1, 2, 3', '0, 1, 2, 3, 4', '4 apenas', 'B', 'Com um único argumento, range(4) começa em 0 e para antes de 4.', 2, 1),
(106, 38, 'Observe: for i in range(3): print(\"A\", i). Qual saída é produzida?', 'A 1 / A 2 / A 3', 'A 0 / A 1 / A 2', 'A 0 / A 1 / A 2 / A 3', 'A 3', 'B', 'O range(3) produz 0, 1 e 2. Cada valor é usado em uma das três repetições.', 3, 1),
(107, 38, 'Qual palavra-chave inicia uma estrutura de repetição desse tipo em Python?', 'repeat', 'loop', 'for', 'again', 'C', 'O laço estudado nesta região é iniciado com a palavra-chave for.', 4, 1),
(108, 38, 'Um aluno escreve for i in range(5): print(i) e afirma que o número 5 será impresso. Qual é o problema no raciocínio?', 'O for nunca imprime números.', 'O range() com um único argumento termina antes do valor usado como limite.', 'A variável i sempre começa em 5.', 'O print() remove o último número.', 'B', 'O limite final de range() não é incluído. Portanto, range(5) produz 0 até 4.', 5, 1),
(109, 39, 'O que range(1, 8, 2) produz?', '1, 2, 3, 4, 5, 6, 7', '1, 3, 5, 7', '2, 4, 6, 8', '1, 4, 7', 'B', 'Começando em 1 e avançando de 2 em 2 antes de chegar a 8, os valores são 1, 3, 5 e 7.', 1, 1),
(110, 39, 'O que range(5) produz?', '1, 2, 3, 4, 5', '0, 1, 2, 3, 4', '0, 1, 2, 3, 4, 5', '5 apenas', 'B', 'Com um argumento, range(5) começa em 0 e termina antes de 5.', 2, 1),
(111, 39, 'Qual valor é impresso pelo último comando? for i in range(2, 7, 2): print(i)', '2', '6', '7', '8', 'B', 'Os valores são 2, 4 e 6. O último deles é 6.', 3, 1),
(112, 39, 'Qual é o resultado de listagem conceitual de range(2, 6)?', '2, 3, 4, 5', '2, 3, 4, 5, 6', '1, 2, 3, 4, 5', '3, 4, 5, 6', 'A', 'O primeiro argumento define o início e o segundo define o limite que não é incluído.', 4, 1),
(113, 39, 'Um aluno quer imprimir 2, 4, 6 e 8 e escolhe range(2, 9, 2). Por que essa escolha funciona?', 'Porque começa em 2, avança de 2 em 2 e para antes de 9.', 'Porque range sempre inclui o limite final.', 'Porque o segundo argumento é ignorado.', 'Porque o terceiro argumento significa quantidade de números.', 'A', 'A sequência começa em 2 e avança de dois em dois: 2, 4, 6, 8. O 9 não é incluído.', 5, 1),
(114, 40, 'No código for i in range(5, 10): print(i), qual é a primeira e qual é a última impressão?', '5 e 10', '4 e 9', '5 e 9', '6 e 10', 'C', 'O início é 5 e o limite 10 não entra. Portanto, a sequência termina em 9.', 1, 1),
(115, 40, 'Qual range gera exatamente os valores 0, 2, 4, 6?', 'range(0, 6, 2)', 'range(0, 7, 2)', 'range(2, 7, 2)', 'range(0, 8, 3)', 'B', 'range(0, 7, 2) gera 0, 2, 4 e 6; o próximo seria 8, que já ultrapassa o limite.', 2, 1),
(116, 40, 'Quantas vezes o corpo executa em for i in range(3, 8)?', '4', '5', '6', '8', 'B', 'Os valores são 3, 4, 5, 6 e 7, totalizando cinco repetições.', 3, 1),
(117, 40, 'Quantos valores existem em range(6)?', '5', '6', '7', '4', 'B', 'range(6) produz 0, 1, 2, 3, 4 e 5: seis valores.', 4, 1),
(118, 40, 'Você precisa executar uma ação exatamente 7 vezes e não precisa dos valores produzidos para outra finalidade. Qual escolha é mais direta?', 'for i in range(7):', 'for i in range(1, 7):', 'for i in range(0, 6):', 'for i in range(7, 0):', 'A', 'range(7) possui exatamente sete valores: 0 a 6. Assim, o corpo executa sete vezes.', 5, 1),
(119, 41, 'O que acontece em contador = 0 seguido de contador = contador + 1?', 'O contador diminui 1.', 'O contador passa a valer 1.', 'O contador vira 0 novamente.', 'O programa cria outro contador.', 'B', 'A expressão usa o valor atual de contador e soma 1, passando de 0 para 1.', 1, 1),
(120, 41, 'Qual será a saída? contador = 0 / for i in range(4): /     contador = contador + 1 / print(contador)', '0', '3', '4', '5', 'C', 'O contador é incrementado uma vez em cada uma das quatro repetições, terminando em 4.', 2, 1),
(121, 41, 'Qual é a diferença mais adequada entre contador e acumulador?', 'O contador registra uma quantidade; o acumulador combina valores para formar um resultado.', 'O contador só pode ser usado com textos.', 'O acumulador nunca muda.', 'Não existe diferença.', 'A', 'Embora ambos sejam atualizados dentro do laço, o contador costuma representar quantidade, enquanto o acumulador mantém um resultado progressivo.', 3, 1),
(122, 41, 'Qual é a finalidade de um contador?', 'Guardar a quantidade de vezes que algo ocorreu.', 'Guardar somente textos.', 'Impedir o for de executar.', 'Definir o limite do Python.', 'A', 'Um contador é usado para registrar uma quantidade, normalmente sendo atualizado a cada ocorrência ou repetição.', 4, 1),
(123, 41, 'Um aluno inicializa contador = 0, mas coloca contador = contador + 1 fora do for. Se o objetivo era contar cada repetição, qual é o problema?', 'A atualização acontece apenas uma vez, e não uma vez por repetição.', 'O contador será atualizado infinitamente.', 'O for deixa de existir.', 'O zero não pode ser usado em Python.', 'A', 'Para contar cada repetição, a atualização precisa ocorrer dentro do corpo do laço.', 5, 1),
(124, 42, 'No código total = 10 / for i in range(3): /     total = total + 2, qual é o valor final?', '12', '14', '16', '20', 'C', 'São três repetições e cada uma acrescenta 2: 10 + 2 + 2 + 2 = 16.', 1, 1),
(125, 42, 'O que caracteriza um acumulador?', 'Uma variável que recebe atualizações para construir um resultado progressivamente.', 'Uma variável que nunca pode mudar.', 'Uma variável usada apenas para controlar o range.', 'Um comando que encerra o programa.', 'A', 'O acumulador começa com um valor inicial e recebe novos valores durante as repetições.', 2, 1),
(126, 42, 'Por que total = 0 costuma aparecer antes de um laço que soma valores?', 'Porque o acumulador precisa ter um valor inicial antes da primeira soma.', 'Porque o for só funciona se houver um zero.', 'Porque 0 é sempre o resultado final.', 'Porque o Python não permite declarar variáveis dentro do laço.', 'A', 'Antes de receber valores, o acumulador precisa começar com um estado conhecido.', 3, 1),
(127, 42, 'Qual trecho calcula corretamente a soma de 1 até 5?', 'total = 0; for i in range(1, 6): total = total + i', 'total = 1; for i in range(1, 5): total = total + i', 'total = 0; for i in range(0, 5): total = total + i', 'total = 0; for i in range(1, 5): total = total + i + 1', 'A', 'range(1, 6) produz exatamente 1, 2, 3, 4 e 5, e todos esses valores são acumulados.', 4, 1),
(128, 42, 'Qual é o valor final? total = 0 / for i in range(1, 4): /     total = total + i', '3', '5', '6', '7', 'C', 'O laço soma 1 + 2 + 3, resultando em 6.', 5, 1),
(129, 43, 'Em um for dentro de outro for, qual laço é executado completamente para cada repetição do laço externo?', 'O laço interno.', 'O laço externo.', 'Nenhum.', 'Somente o primeiro comando do programa.', 'A', 'A cada volta do laço externo, o laço interno começa novamente e executa todas as suas repetições.', 1, 1),
(130, 43, 'Qual sequência de pares aparece primeiro? for i in range(2): /     for j in range(2): /         print(i, j)', '(0,0), (0,1), (1,0), (1,1)', '(0,0), (1,0), (0,1), (1,1)', '(1,1), (1,0), (0,1), (0,0)', '(0,1), (0,0), (1,1), (1,0)', 'A', 'O primeiro i é 0, e o laço interno percorre j=0 e j=1 antes de o i passar para 1.', 2, 1),
(131, 43, 'Quantas vezes o print() executa? for i in range(2): /     for j in range(3): /         print(\"X\")', '3', '5', '6', '9', 'C', 'São 2 repetições externas e 3 internas para cada uma: 2 × 3 = 6.', 3, 1),
(132, 43, 'Quantas vezes o print() executa? for i in range(3): /     for j in range(2): /         print(i, j)', '5', '6', '3', '2', 'B', 'O laço interno executa duas vezes para cada uma das três repetições externas: 3 × 2 = 6.', 4, 1),
(133, 43, 'Um aluno diz que for i in range(4): for j in range(3): executa 4 + 3 = 7 vezes. Por que esse raciocínio está errado?', 'Porque o laço interno executa três vezes para cada uma das quatro repetições externas, totalizando 12.', 'Porque os dois laços executam apenas uma vez.', 'Porque range não pode ser usado em laços aninhados.', 'Porque a soma correta seria 4 - 3.', 'A', 'Em laços aninhados, a quantidade total de execuções do corpo é o produto das quantidades: 4 × 3 = 12.', 5, 1),
(134, 44, 'Qual código imprime os números 2, 4, 6 e 8 e depois imprime a soma 20?', 'soma=0; for n in range(2,9,2): print(n); soma=soma+n; print(soma)', 'soma=0; for n in range(2,10,2): print(n); soma=soma+n; print(soma)', 'soma=0; for n in range(2,9): print(n); soma=soma+n; print(soma)', 'soma=0; for n in range(1,9,2): print(n); soma=soma+n; print(soma)', 'B', 'range(2,10,2) produz 2, 4, 6 e 8. A soma desses valores é 20.', 1, 1),
(135, 44, 'Qual sequência de passos é mais adequada para resolver um problema com for?', 'Identificar a repetição, definir o range, inicializar variáveis e atualizar o resultado.', 'Escolher um resultado e depois inventar o problema.', 'Usar sempre dois fors, mesmo sem necessidade.', 'Começar pelo print final e ignorar os valores.', 'A', 'Planejar a repetição antes de codificar ajuda a escolher a estrutura correta e a controlar o estado das variáveis.', 2, 1),
(136, 44, 'Qual solução melhor demonstra domínio da região para calcular quantos números pares existem entre 0 e 10, inclusive?', 'contador=0; for n in range(0,11,2): contador=contador+1', 'contador=0; for n in range(0,10,1): contador=contador+2', 'contador=0; for n in range(2,11,2): contador=contador+2', 'contador=0; for n in range(0,11,3): contador=contador+1', 'A', 'range(0,11,2) produz 0, 2, 4, 6, 8 e 10. São seis valores, e o contador registra cada um.', 3, 1),
(137, 44, 'Qual é a saída? soma = 0 / for n in range(2, 6): /     soma = soma + n / print(soma)', '10', '12', '14', '15', 'C', 'O acumulador soma 2 + 3 + 4 + 5. O resultado final é 14.', 4, 1),
(138, 44, 'Um programa precisa somar 1 até 10. Qual erro existe em usar total = 0 e for n in range(1,10)?', 'O 1 não será incluído.', 'O 10 não será incluído.', 'O total não pode começar em zero.', 'O for sempre repete dez vezes.', 'B', 'range(1,10) termina antes de 10, portanto soma apenas 1 até 9. Para incluir 10, é necessário usar range(1,11).', 5, 1),
(139, 45, 'O que caracteriza uma repetição condicional?', 'Ela continua enquanto uma condição for verdadeira.', 'Ela sempre executa exatamente duas vezes.', 'Ela só pode ser usada com textos.', 'Ela nunca precisa de uma condição.', 'A', 'A alternativa correta descreve diretamente o comportamento estudado nesta aula.', 1, 1),
(140, 45, 'Se uma condição de repetição continua verdadeira, o que acontece?', 'O bloco pode ser executado novamente.', 'O programa obrigatoriamente termina.', 'A variável é apagada.', 'O Python transforma o while em for.', 'A', 'A alternativa correta descreve diretamente o comportamento estudado nesta aula.', 2, 1),
(141, 45, 'Qual situação combina melhor com uma repetição condicional?', 'Continuar repetindo enquanto uma condição for verdadeira.', 'Executar uma instrução apenas uma vez.', 'Criar uma variável sem atribuir valor.', 'Exibir um texto sem repetição.', 'A', 'A alternativa correta descreve diretamente o comportamento estudado nesta aula.', 3, 1),
(142, 45, 'Por que uma repetição condicional precisa de uma condição?', 'Para determinar quando a repetição continua ou termina.', 'Para criar automaticamente uma lista.', 'Para impedir qualquer repetição.', 'Para transformar o código em comentário.', 'A', 'A alternativa correta descreve diretamente o comportamento estudado nesta aula.', 4, 1),
(143, 45, 'Qual ideia está mais relacionada ao while?', 'Repetir enquanto uma condição for verdadeira.', 'Repetir somente uma quantidade fixa escrita no nome da variável.', 'Executar somente a primeira linha do programa.', 'Repetir apenas comandos print().', 'A', 'A alternativa correta descreve diretamente o comportamento estudado nesta aula.', 5, 1),
(144, 46, 'O que o while faz?', 'Executa o bloco enquanto sua condição for verdadeira.', 'Executa o bloco somente quando a condição for falsa.', 'Executa sempre exatamente três vezes.', 'Executa apenas comandos de entrada.', 'A', 'A alternativa correta corresponde ao funcionamento do while e à análise da condição.', 1, 1),
(145, 46, 'Quantas vezes o bloco abaixo é executado?\\n\\n```python\\nx = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x + 1\\n```', '3 vezes', '2 vezes', '4 vezes', '1 vez', 'A', 'A alternativa correta corresponde ao funcionamento do while e à análise da condição.', 2, 1),
(146, 46, 'O que acontece primeiro em um while?', 'A condição é verificada.', 'A variável é apagada.', 'O laço é encerrado automaticamente.', 'O programa pula para o final.', 'A', 'A alternativa correta corresponde ao funcionamento do while e à análise da condição.', 3, 1),
(147, 46, 'Qual alteração permite que este while avance?\\n\\n```python\\nx = 1\\nwhile x <= 3:\\n    print(x)\\n```', 'Adicionar uma atualização de x dentro do laço.', 'Remover a condição.', 'Trocar x por print.', 'Colocar o while dentro de uma string.', 'A', 'A alternativa correta corresponde ao funcionamento do while e à análise da condição.', 4, 1),
(148, 46, 'Qual saída é produzida?\\n\\n```python\\nx = 2\\nwhile x <= 4:\\n    print(x)\\n    x = x + 1\\n```', '2\\n3\\n4', '2\\n3', '3\\n4\\n5', '2\\n4', 'A', 'A alternativa correta corresponde ao funcionamento do while e à análise da condição.', 5, 1),
(149, 47, 'Em um while, a condição de parada serve para:', 'Definir quando a repetição deve deixar de continuar.', 'Criar uma variável automaticamente.', 'Fazer o print aparecer em negrito.', 'Impedir a primeira verificação.', 'A', 'A alternativa correta considera a condição de repetição e o momento em que ela deixa de ser verdadeira.', 1, 1),
(150, 47, 'Qual condição faz o laço parar depois de x chegar a 4?\\n\\n```python\\nx = 1\\nwhile x < 4:\\n    x = x + 1\\n```', 'x < 4', 'x > 4', 'x == 1', 'x <= 10', 'A', 'A alternativa correta considera a condição de repetição e o momento em que ela deixa de ser verdadeira.', 2, 1),
(151, 47, 'Qual é o principal problema neste código?\\n\\n```python\\nx = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x + 2\\n```', 'O valor de x não passa por 2, mas o laço ainda pode terminar.', 'O while nunca pode terminar.', 'print() não funciona dentro de while.', 'x não pode receber novos valores.', 'A', 'A alternativa correta considera a condição de repetição e o momento em que ela deixa de ser verdadeira.', 3, 1),
(152, 47, 'Se x começa em 5 e a condição é `x < 5`, quantas vezes o bloco será executado?', 'Nenhuma.', 'Uma.', 'Cinco.', 'Infinitas.', 'A', 'A alternativa correta considera a condição de repetição e o momento em que ela deixa de ser verdadeira.', 4, 1),
(153, 47, 'Qual pergunta é mais importante ao analisar a parada de um while?', 'O que faz a condição deixar de ser verdadeira?', 'Qual é o nome do arquivo?', 'Quantos espaços há no print?', 'Qual variável foi criada primeiro?', 'A', 'A alternativa correta considera a condição de repetição e o momento em que ela deixa de ser verdadeira.', 5, 1),
(154, 48, 'Qual alteração permite que x chegue a 3?\\n\\n```python\\nx = 1\\nwhile x < 3:\\n    print(x)\\n```', 'Adicionar `x = x + 1` dentro do laço.', 'Adicionar outro print.', 'Trocar x por texto.', 'Remover a condição.', 'A', 'A alternativa correta mostra como a atualização da variável interfere no andamento do while.', 1, 1),
(155, 48, 'Qual saída é produzida?\\n\\n```python\\nx = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x + 1\\n```', '1\\n2\\n3', '1\\n2', '2\\n3', '1\\n3', 'A', 'A alternativa correta mostra como a atualização da variável interfere no andamento do while.', 2, 1),
(156, 48, 'Por que atualizar uma variável pode ser necessário dentro de um while?', 'Porque a atualização pode alterar a condição até alcançar a parada.', 'Porque toda variável precisa ser atualizada exatamente duas vezes.', 'Porque print() só funciona depois de uma atualização.', 'Porque while não aceita condições.', 'A', 'A alternativa correta mostra como a atualização da variável interfere no andamento do while.', 3, 1),
(157, 48, 'Qual código termina corretamente?', 'x = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x + 1', 'x = 1\\nwhile x <= 3:\\n    print(x)', 'x = 3\\nwhile x >= 1:\\n    print(x)', 'x = 1\\nwhile x <= 3:\\n    x = x - 1', 'A', 'A alternativa correta mostra como a atualização da variável interfere no andamento do while.', 4, 1),
(158, 48, 'Se x começa em 3 e dentro do while fazemos `x = x - 1`, qual direção x toma?', 'Vai diminuindo.', 'Vai aumentando.', 'Fica sempre igual.', 'Vira texto.', 'A', 'A alternativa correta mostra como a atualização da variável interfere no andamento do while.', 5, 1),
(159, 49, 'O que é um loop infinito?', 'Uma repetição que não alcança sua condição de parada.', 'Uma repetição que executa apenas uma vez.', 'Um erro que ocorre somente em print().', 'Uma variável que recebe zero.', 'A', 'A alternativa correta identifica a causa ou prevenção do comportamento analisado.', 1, 1),
(160, 49, 'Qual é o problema neste código?\\n\\n```python\\nx = 1\\nwhile x <= 3:\\n    print(x)\\n```', 'x nunca é atualizado.', 'print() não pode estar no while.', 'A condição é sempre falsa.', 'x não pode começar em 1.', 'A', 'A alternativa correta identifica a causa ou prevenção do comportamento analisado.', 2, 1),
(161, 49, 'Qual código tem uma atualização que permite alcançar a parada?', 'x = 1\\nwhile x <= 3:\\n    x = x + 1', 'x = 1\\nwhile x <= 3:\\n    print(x)', 'x = 1\\nwhile x <= 3:\\n    x = x', 'x = 1\\nwhile x <= 3:\\n    x = x - 1', 'A', 'A alternativa correta identifica a causa ou prevenção do comportamento analisado.', 3, 1),
(162, 49, 'Se a condição é `x < 5` e x começa em 5, o while entra no bloco?', 'Não, porque a condição já é falsa.', 'Sim, exatamente cinco vezes.', 'Sim, uma vez.', 'Somente depois de print().', 'A', 'A alternativa correta identifica a causa ou prevenção do comportamento analisado.', 4, 1),
(163, 49, 'Ao revisar um while, qual verificação ajuda a evitar loops infinitos?', 'Verificar se os valores usados na condição mudam de forma adequada.', 'Remover todas as variáveis.', 'Adicionar mais comandos print().', 'Fazer a condição sempre verdadeira.', 'A', 'A alternativa correta identifica a causa ou prevenção do comportamento analisado.', 5, 1),
(164, 50, 'O que o break faz dentro de um laço?', 'Encerra imediatamente o laço.', 'Repete o bloco sem verificar a condição.', 'Aumenta automaticamente uma variável.', 'Cria uma nova repetição.', 'A', 'A alternativa correta descreve o papel do comando de controle apresentado.', 1, 1),
(165, 50, 'O que o continue faz?', 'Pula a repetição atual e segue para a próxima iteração.', 'Encerra todo o programa.', 'Cria uma variável.', 'Transforma while em for.', 'A', 'A alternativa correta descreve o papel do comando de controle apresentado.', 2, 1),
(166, 50, 'Qual saída é produzida?\\n\\n```python\\nx = 1\\nwhile x <= 4:\\n    if x == 3:\\n        break\\n    print(x)\\n    x = x + 1\\n```', '1\\n2', '1\\n2\\n3\\n4', '3\\n4', '1\\n3', 'A', 'A alternativa correta descreve o papel do comando de controle apresentado.', 3, 1),
(167, 50, 'Em qual situação break pode ser útil?', 'Quando uma condição encontrada dentro do laço indica que é hora de parar.', 'Quando queremos criar uma variável.', 'Quando queremos repetir uma linha exatamente uma vez.', 'Quando queremos imprimir sem executar o código.', 'A', 'A alternativa correta descreve o papel do comando de controle apresentado.', 4, 1),
(168, 50, 'Qual comando é mais adequado para pular a repetição atual sem encerrar o laço?', 'continue', 'break', 'while', 'for', 'A', 'A alternativa correta descreve o papel do comando de controle apresentado.', 5, 1),
(169, 51, 'Qual afirmação diferencia melhor for e while?', 'for é útil com sequências ou quantidade conhecida; while depende de uma condição.', 'while só pode repetir duas vezes.', 'for nunca pode usar variáveis.', 'while só funciona com números.', 'A', 'A alternativa correta aplica a diferença entre for e while à situação proposta.', 1, 1),
(170, 51, 'Qual estrutura combina melhor com imprimir os números de 1 a 5?', 'for', 'while', 'if sem repetição', 'print isolado', 'A', 'A alternativa correta aplica a diferença entre for e while à situação proposta.', 2, 1),
(171, 51, 'Qual estrutura combina melhor com repetir enquanto uma variável for menor que 10?', 'while', 'for sem nenhuma condição ou sequência', 'print', 'input', 'A', 'A alternativa correta aplica a diferença entre for e while à situação proposta.', 3, 1),
(172, 51, 'Qual código usa for para percorrer uma sequência de números?', 'for x in range(1, 4):\\n    print(x)', 'while x < 4:\\n    print(x)', 'if x < 4:\\n    print(x)', 'print(range)', 'A', 'A alternativa correta aplica a diferença entre for e while à situação proposta.', 4, 1),
(173, 51, 'Se a quantidade de repetições é conhecida desde o início, qual escolha costuma ser mais direta?', 'for', 'while', 'break sozinho', 'continue sozinho', 'A', 'A alternativa correta aplica a diferença entre for e while à situação proposta.', 5, 1),
(174, 52, 'Qual código usa while para contar de 1 até 3?', 'x = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x + 1', 'x = 1\\nwhile x <= 3:\\n    print(x)\\n    x = x', 'x = 1\\nwhile x <= 3:\\n    x = x - 1', 'x = 3\\nwhile x <= 1:\\n    print(x)', 'A', 'A alternativa correta combina os recursos da região para resolver o problema proposto.', 1, 1),
(175, 52, 'O que deve ser analisado primeiro ao resolver um problema com while?', 'Qual condição mantém a repetição e qual evento faz a repetição parar.', 'Qual nome será dado ao arquivo.', 'Quantos prints podem ser usados.', 'Qual código parece maior.', 'A', 'A alternativa correta combina os recursos da região para resolver o problema proposto.', 2, 1),
(176, 52, 'Qual solução evita um loop infinito?', 'Atualizar a variável de controle de modo que a condição possa se tornar falsa.', 'Manter a variável de controle sempre igual.', 'Usar uma condição que nunca muda.', 'Remover a condição do while.', 'A', 'A alternativa correta combina os recursos da região para resolver o problema proposto.', 3, 1),
(177, 52, 'Qual saída é produzida?\\n\\n```python\\nx = 1\\ntotal = 0\\nwhile x <= 3:\\n    total = total + x\\n    x = x + 1\\nprint(total)\\n```', '6', '3', '5', '10', 'A', 'A alternativa correta combina os recursos da região para resolver o problema proposto.', 4, 1),
(178, 52, 'Um programa deve parar quando encontrar o número 0 em uma sequência de valores lidos. Qual recurso pode ser usado para encerrar a repetição imediatamente ao encontrar 0?', 'break', 'continue', 'for', 'print', 'A', 'A alternativa correta combina os recursos da região para resolver o problema proposto.', 5, 1),
(299, 53, 'Um programa deve liberar a travessia somente quando uma ponte estiver aberta. Qual é a melhor forma de pensar essa situação antes de escrever o código?', 'Escolher uma condição que possa ser avaliada como verdadeira ou falsa.', 'Criar um laço de repetição imediatamente.', 'Escolher uma variável aleatória e ignorar a regra.', 'Escrever todas as ações sem verificar a situação.', 'A', 'Uma decisão precisa de uma condição que determine se o caminho deve ser seguido.', 1, 1),
(300, 53, 'Considere `idade = 17`. Qual é o resultado de `idade >= 18`?', 'True', 'False', '17', '18', 'B', '17 não é maior nem igual a 18, então a comparação resulta em False.', 2, 1),
(301, 53, 'Um algoritmo tem a regra: \'Se a senha estiver correta, mostrar Acesso liberado.\' Qual elemento representa a decisão?', 'A mensagem exibida.', 'A condição que verifica se a senha está correta.', 'O nome do programa.', 'A quantidade de linhas.', 'B', 'A condição é a parte que determina se a ação deve acontecer.', 3, 1),
(302, 53, 'Um programa precisa fazer uma escolha diferente conforme o valor de uma nota. Por que uma decisão é mais adequada do que uma repetição?', 'Porque o problema pede a escolha de um caminho, não a execução de várias repetições.', 'Porque decisões sempre executam todas as alternativas.', 'Porque repetição só funciona com textos.', 'Porque decisões não precisam de condições.', 'A', 'A decisão escolhe um caminho com base em uma condição; repetição resolve outro tipo de necessidade.', 4, 1),
(303, 53, 'Qual situação exige mais claramente uma estrutura de decisão?', 'Mostrar uma mensagem diferente conforme a idade seja maior ou menor que 18.', 'Imprimir o mesmo texto três vezes.', 'Guardar o nome de uma pessoa em uma variável.', 'Somar dois números sempre da mesma maneira.', 'A', 'A mensagem depende de uma condição, então existem caminhos diferentes a escolher.', 5, 1),
(304, 54, 'Qual operador verifica se dois valores são iguais?', '=', '==', '!=', '<=', 'B', '== compara valores; = é usado para atribuição.', 1, 1),
(305, 54, 'Qual é o resultado de `12 < 8`?', 'True', 'False', '12', '8', 'B', '12 não é menor que 8, portanto a expressão é False.', 2, 1),
(306, 54, 'Considere `pontos = 70`. Qual comparação é verdadeira?', 'pontos < 70', 'pontos != 70', 'pontos >= 70', 'pontos > 70', 'C', '70 é maior ou igual a 70, então a terceira comparação é verdadeira.', 3, 1),
(307, 54, 'Um programa deve aceitar somente valores até 10, incluindo o próprio 10. Qual condição representa a regra?', 'valor < 10', 'valor <= 10', 'valor > 10', 'valor == 10 and valor > 10', 'B', '<= inclui todos os valores menores e também o próprio 10.', 4, 1),
(308, 54, 'Um estudante escreveu `idade = 18` e depois `idade == 18`. O que a segunda linha faz?', 'Troca o valor de idade.', 'Compara idade com 18 e produz True ou False.', 'Cria uma nova variável chamada 18.', 'Converte idade para texto.', 'B', '== é um operador de comparação e retorna um valor lógico.', 5, 1),
(309, 55, 'Qual estrutura executa um bloco somente quando uma condição é verdadeira?', 'if', 'else', 'elif', 'and', 'A', 'if verifica a condição e executa seu bloco quando ela é verdadeira.', 1, 1),
(310, 55, 'O que acontece com `if 5 > 8: print(\'A\')`?', 'A é impresso.', 'Nada do bloco é executado.', 'O programa imprime False.', 'O bloco é repetido.', 'B', '5 > 8 é False, então o bloco do if não é executado.', 2, 1),
(311, 55, 'Por que a indentação é importante dentro de um if?', 'Ela indica quais instruções pertencem ao bloco condicionado.', 'Ela transforma números em textos.', 'Ela substitui os operadores de comparação.', 'Ela faz o if repetir automaticamente.', 'A', 'A indentação define o bloco de instruções controlado pelo if.', 3, 1),
(312, 55, 'Considere `temperatura = 31` e `if temperatura > 30: print(\'Quente\')`. Qual saída ocorre?', 'Nada', 'False', 'Quente', '30', 'C', '31 > 30 é verdadeiro, então o print é executado.', 4, 1),
(313, 55, 'Qual código verifica corretamente se `saldo` é suficiente para pagar uma compra de 50?', 'if saldo = 50: print(\'Pode pagar\')', 'if saldo >= 50: print(\'Pode pagar\')', 'if saldo => 50: print(\'Pode pagar\')', 'if saldo >== 50: print(\'Pode pagar\')', 'B', 'A regra de suficiência inclui o valor 50, então >= é o operador correto.', 5, 1),
(314, 56, 'Qual é a função do else?', 'Criar um caminho quando a condição do if é falsa.', 'Repetir o if.', 'Comparar dois valores automaticamente.', 'Declarar uma variável.', 'A', 'else representa o caminho alternativo quando o if não é atendido.', 1, 1),
(315, 56, 'Com `idade = 15`, qual mensagem aparece? `if idade >= 18: print(\'adulto\') else: print(\'menor\')`', 'adulto', 'menor', 'False', '18', 'B', '15 >= 18 é falso, então o bloco do else é executado.', 2, 1),
(316, 56, 'Se a regra é \'nota 60 ou mais é aprovação\', por que `nota > 60` está incorreto para a fronteira?', 'Porque 60 também deve ser aprovado.', 'Porque 60 nunca pode ser comparado.', 'Porque > significa maior ou igual.', 'Porque o else não pode ser usado.', 'A', 'O enunciado inclui o valor 60; por isso a comparação precisa usar >=.', 3, 1),
(317, 56, 'Em um if/else simples, quantos caminhos são executados para uma única execução?', 'Os dois sempre.', 'Nenhum sempre.', 'Apenas um dos dois.', 'Um número aleatório de caminhos.', 'C', 'A condição é verdadeira ou falsa, então somente um dos blocos é executado.', 4, 1),
(318, 56, 'Qual solução representa \'se houver ingresso, entre; caso contrário, mostre que falta ingresso\'?', 'if ingresso == 1: print(\'Entre\') else: print(\'Falta ingresso\')', 'if ingresso = 1: print(\'Entre\') else: print(\'Falta ingresso\')', 'if ingresso != 1: print(\'Entre\') else: print(\'Falta ingresso\')', 'if ingresso: 1 print(\'Entre\') else print(\'Falta ingresso\')', 'A', 'A condição usa comparação e o else cobre o caso em que o ingresso não foi encontrado.', 5, 1),
(319, 57, 'Para que serve o elif?', 'Adicionar outro caminho condicionado depois do if.', 'Repetir todas as condições.', 'Substituir variáveis.', 'Criar uma entrada de teclado.', 'A', 'elif permite testar uma nova condição quando as anteriores não foram atendidas.', 1, 1),
(320, 57, 'Em uma cadeia if/elif/else, como as condições são avaliadas?', 'De baixo para cima.', 'Todas ao mesmo tempo e todos os blocos são executados.', 'De cima para baixo, parando na primeira condição verdadeira.', 'Somente o else é avaliado.', 'C', 'A cadeia é avaliada em ordem e a primeira condição verdadeira determina o caminho.', 2, 1),
(321, 57, 'Com `pontos = 95`, qual classificação resulta? `if pontos >= 90: print(\'ouro\') elif pontos >= 70: print(\'prata\') else: print(\'bronze\')`', 'ouro', 'prata', 'bronze', '95', 'A', '95 atende à primeira condição, então o caminho ouro é escolhido.', 3, 1),
(322, 57, 'Por que colocar `pontos >= 70` antes de `pontos >= 90` pode ser um erro?', 'Porque valores como 95 satisfazem a primeira condição e nunca chegam ao teste de 90.', 'Porque elif só aceita números menores que 70.', 'Porque >= não funciona com pontos.', 'Porque else sempre executa antes.', 'A', 'A ordem importa: uma condição mais ampla pode capturar valores que deveriam chegar a uma condição mais específica.', 4, 1),
(323, 57, 'Qual cadeia representa corretamente: 0–59 recuperação, 60–89 aprovado, 90+ excelente?', 'if p >= 90: excelente; elif p >= 60: aprovado; else: recuperação', 'if p >= 60: aprovado; elif p >= 90: excelente; else: recuperação', 'if p < 59: recuperação; else: excelente', 'if p == 90: excelente; else: aprovado', 'A', 'Testar primeiro a maior faixa e depois a faixa intermediária evita capturar 90+ cedo demais.', 5, 1),
(324, 58, 'O que `and` exige para resultar em True?', 'Pelo menos uma condição verdadeira.', 'As duas condições verdadeiras.', 'As duas condições falsas.', 'Nenhuma condição.', 'B', 'and só resulta em True quando todas as condições ligadas por ele são verdadeiras.', 1, 1),
(325, 58, 'Qual expressão é verdadeira quando pelo menos uma das condições acontece?', 'a and b', 'a or b', 'not a', 'a == b', 'B', 'or resulta em True quando pelo menos uma das condições é verdadeira.', 2, 1),
(326, 58, 'Qual é o resultado de `not True`?', 'True', 'False', '1', 'None', 'B', 'not inverte o valor lógico: True vira False.', 3, 1),
(327, 58, 'Considere `idade = 20` e `ingresso = 0`. Qual é o resultado de `idade >= 18 and ingresso == 1`?', 'True', 'False', '20', '0', 'B', 'A idade atende, mas o ingresso não. Como and exige as duas condições, o resultado é False.', 4, 1),
(328, 58, 'Um portão deve abrir se houver cartão válido OU senha correta. Qual operador representa essa regra?', 'and', 'or', 'not', '!=', 'B', 'Como qualquer uma das duas condições pode liberar o acesso, usamos or.', 5, 1),
(329, 59, 'Em uma decisão aninhada, quando a segunda condição pode ser verificada?', 'Sempre antes da primeira.', 'Somente quando o fluxo chega ao bloco que contém a segunda condição.', 'Somente quando o programa termina.', 'Nunca.', 'B', 'A decisão interna pertence ao bloco externo e só é alcançada quando esse caminho é executado.', 1, 1),
(330, 59, 'Qual é o principal papel da indentação em decisões aninhadas?', 'Mostrar a qual bloco cada instrução pertence.', 'Aumentar o valor de uma variável.', 'Trocar if por else.', 'Repetir o código.', 'A', 'A indentação define os níveis dos blocos condicionais.', 2, 1),
(331, 59, 'Se `idade = 16`, o que acontece em `if idade >= 18: if ingresso == 1: print(\'entra\') else: print(\'sem ingresso\') else: print(\'idade insuficiente\')`?', 'entra', 'sem ingresso', 'idade insuficiente', 'Nada', 'C', 'A primeira condição é falsa, então o programa vai diretamente para o else externo.', 3, 1),
(332, 59, 'Qual situação é um bom exemplo de decisão aninhada?', 'Verificar primeiro se a pessoa pode entrar e só então verificar se ela possui ingresso.', 'Somar dois números.', 'Imprimir o mesmo texto cinco vezes.', 'Guardar um nome em uma variável.', 'A', 'A segunda verificação depende do resultado da primeira, caracterizando aninhamento.', 4, 1),
(333, 59, 'Uma regra diz: se idade >= 18, verificar ingresso; caso contrário, negar por idade. Qual organização preserva essa dependência?', 'Um if externo para idade e, dentro dele, outro if para ingresso.', 'Um else sem if.', 'Duas atribuições de idade.', 'Um print sem condição.', 'A', 'A idade é a primeira decisão; somente no caminho permitido faz sentido verificar o ingresso.', 5, 1),
(334, 60, 'Qual é a melhor primeira etapa para resolver um problema com várias condições?', 'Escrever o código imediatamente.', 'Listar os dados, regras e possíveis respostas.', 'Escolher o operador aleatoriamente.', 'Ignorar casos de fronteira.', 'B', 'Organizar entradas, regras e saídas antes do código reduz erros de lógica.', 1, 1),
(335, 60, 'Por que casos de fronteira são importantes?', 'Porque testam exatamente os valores em que uma regra muda de caminho.', 'Porque sempre causam erro de sintaxe.', 'Porque substituem todos os outros testes.', 'Porque só funcionam com strings.', 'A', 'Valores como 60 em uma regra >= 60 ajudam a verificar se a fronteira foi implementada corretamente.', 2, 1),
(336, 60, 'Um programa classifica 90 como \'aprovado\' em vez de \'excelente\', apesar da regra dizer 90 ou mais é excelente. Qual causa é mais provável?', 'A condição de excelente está depois de uma condição mais ampla que já captura 90.', 'O programa precisa de um laço.', 'O número 90 não pode ser comparado.', 'else sempre vem antes de if.', 'A', 'Uma condição como >= 60 colocada antes de >= 90 captura 90 e impede que a segunda seja alcançada.', 3, 1),
(337, 60, 'Qual estratégia ajuda a corrigir uma decisão que produz saída errada?', 'Mudar várias condições ao mesmo tempo.', 'Descobrir qual condição foi avaliada de forma diferente do esperado e testar novamente.', 'Remover todos os if.', 'Trocar números por textos sem analisar a regra.', 'B', 'A depuração eficiente isola a condição responsável pelo caminho incorreto.', 4, 1),
(338, 60, 'Um sistema precisa classificar: menor de 13 = criança; 13–17 = adolescente; 18+ = adulto. Qual estrutura é mais adequada?', 'if idade >= 18 ... elif idade >= 13 ... else ...', 'if idade >= 13 ... else ... sem tratar 18', 'Somente if idade == 18', 'Somente else', 'A', 'A primeira condição trata 18+, a segunda trata 13–17 e o else fica com menores de 13.', 5, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `regioes`
--

CREATE TABLE `regioes` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `ordem` tinyint(3) UNSIGNED NOT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `ativa` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `regioes`
--

INSERT INTO `regioes` (`id`, `nome`, `descricao`, `ordem`, `imagem`, `ativa`) VALUES
(1, 'Floresta da Sequência', 'Aprenda lógica, algoritmos e organização de passos.', 1, 'region-floresta.png', 1),
(2, 'Vale das Decisões', 'Aprenda comparacoes, condicoes, if, else, elif e operadores logicos para tomar decisoes em programas.', 2, NULL, 1),
(3, 'Montanhas da Repetição', 'Aprenda o laço for, range(), contadores, acumuladores e laços aninhados.', 3, 'region-montanhas.png', 1),
(4, 'Cavernas da Repetição', 'Região dedicada às repetições condicionais, ao while, às condições de parada, break, continue e à escolha entre for e while.', 4, 'region-cavernas.png', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tentativas_questoes`
--

CREATE TABLE `tentativas_questoes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `questao_id` int(10) UNSIGNED NOT NULL,
  `alternativa_marcada` char(1) NOT NULL,
  `correta` tinyint(1) NOT NULL DEFAULT 0,
  `respondida_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tentativas_questoes`
--

INSERT INTO `tentativas_questoes` (`id`, `usuario_id`, `questao_id`, `alternativa_marcada`, `correta`, `respondida_em`) VALUES
(1, 2, 1, 'C', 0, '2026-12-03 17:29:51'),
(2, 2, 1, 'C', 0, '2026-12-03 17:30:39'),
(3, 2, 1, 'B', 1, '2026-12-03 17:30:50'),
(4, 2, 2, 'B', 0, '2026-12-03 17:32:32'),
(5, 2, 3, 'B', 0, '2026-12-03 17:32:44'),
(6, 2, 3, 'D', 0, '2026-12-03 17:32:46'),
(7, 2, 3, 'C', 0, '2026-12-03 17:32:48'),
(8, 2, 3, 'B', 0, '2026-12-03 17:32:50'),
(9, 2, 3, 'A', 1, '2026-12-03 17:32:53'),
(10, 2, 11, 'B', 1, '2026-12-03 17:34:31'),
(11, 2, 6, 'B', 1, '2026-12-03 17:35:41'),
(12, 2, 7, 'C', 1, '2026-12-03 17:35:47'),
(13, 2, 8, 'C', 0, '2026-12-03 17:35:55'),
(14, 2, 8, 'C', 0, '2026-12-03 17:35:58'),
(15, 2, 8, 'D', 1, '2026-12-03 17:36:02'),
(16, 2, 9, 'A', 1, '2026-12-03 17:36:09'),
(17, 2, 10, 'C', 1, '2026-12-03 17:36:18'),
(18, 2, 118, 'A', 1, '2026-12-03 18:32:12'),
(19, 3, 1, 'B', 1, '2026-12-03 18:39:11'),
(20, 3, 2, 'C', 1, '2026-12-03 18:39:15'),
(21, 3, 3, 'A', 1, '2026-12-03 18:39:19'),
(22, 3, 4, 'D', 1, '2026-12-03 18:39:24'),
(23, 3, 5, 'C', 1, '2026-12-03 18:39:28'),
(24, 3, 6, 'B', 1, '2026-12-03 18:39:51'),
(25, 3, 7, 'C', 1, '2026-12-03 18:39:57'),
(26, 3, 8, 'D', 1, '2026-12-03 18:40:04'),
(27, 3, 9, 'A', 1, '2026-12-03 18:40:08'),
(28, 3, 10, 'C', 1, '2026-12-03 18:40:16'),
(29, 3, 11, 'B', 1, '2026-12-03 18:40:30'),
(30, 3, 12, 'C', 1, '2026-12-03 18:40:45'),
(31, 3, 13, 'C', 1, '2026-12-03 18:40:58'),
(32, 3, 14, 'B', 1, '2026-12-03 18:41:11'),
(33, 3, 15, 'B', 1, '2026-12-03 18:41:26'),
(34, 3, 16, 'C', 0, '2026-12-03 19:14:10'),
(35, 3, 16, 'C', 0, '2026-12-03 19:14:31'),
(36, 3, 16, 'B', 0, '2026-12-03 19:14:48'),
(37, 3, 16, 'D', 0, '2026-12-03 19:14:49'),
(38, 3, 16, 'A', 1, '2026-12-03 19:14:51'),
(39, 3, 17, 'B', 1, '2026-12-03 19:23:21'),
(40, 3, 18, 'A', 1, '2026-12-03 19:32:50');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `tipo` enum('aluno','admin') DEFAULT 'aluno',
  `xp` int(10) UNSIGNED DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `usuario`, `senha`, `tipo`, `xp`, `criado_em`) VALUES
(2, 'kess', 'kessily@gmail.com', 'kess', '$2y$10$CF7rM7fbn14L6f4S4zI/n.vbCjJGqYQxSEXrY3OPNaI6ZBBPwl1nS', 'admin', 119, '2026-11-11 19:32:18'),
(3, 'gabi', 'g@gmail.com', 'gabixf', '$2y$10$CvzRnX/wvdIk7Yvo2DwNhuKOwXEdeAzuobcQI1fpOsNrACY1Vw29K', 'aluno', 250, '2026-12-03 18:38:44');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_conquistas`
--

CREATE TABLE `usuario_conquistas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `conquista_id` int(10) UNSIGNED NOT NULL,
  `desbloqueada_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario_conquistas`
--

INSERT INTO `usuario_conquistas` (`id`, `usuario_id`, `conquista_id`, `desbloqueada_em`) VALUES
(1, 2, 3, '2026-12-01 19:36:10'),
(10, 2, 2, '2026-12-03 17:34:31'),
(22, 2, 1, '2026-12-03 17:54:02'),
(31, 3, 2, '2026-12-03 18:39:28'),
(42, 3, 1, '2026-12-03 18:41:56'),
(75, 3, 3, '2026-12-03 19:55:59');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `aulas`
--
ALTER TABLE `aulas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_aula_ordem_regiao` (`regiao_id`,`ordem`);

--
-- Índices de tabela `conquistas`
--
ALTER TABLE `conquistas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `exercicios`
--
ALTER TABLE `exercicios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_exercicio_ordem_aula` (`aula_id`,`ordem`);

--
-- Índices de tabela `missoes`
--
ALTER TABLE `missoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_missao_regiao` (`regiao_id`);

--
-- Índices de tabela `progresso`
--
ALTER TABLE `progresso`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_progresso_exercicio` (`usuario_id`,`exercicio_id`),
  ADD UNIQUE KEY `uq_progresso_missao` (`usuario_id`,`missao_id`),
  ADD UNIQUE KEY `uq_progresso_regiao` (`usuario_id`,`regiao_id`),
  ADD KEY `exercicio_id` (`exercicio_id`),
  ADD KEY `missao_id` (`missao_id`),
  ADD KEY `regiao_id` (`regiao_id`);

--
-- Índices de tabela `progresso_questoes`
--
ALTER TABLE `progresso_questoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_progresso_questao` (`usuario_id`,`questao_id`),
  ADD KEY `fk_progresso_questao_questao` (`questao_id`);

--
-- Índices de tabela `questoes`
--
ALTER TABLE `questoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_questao_ordem` (`aula_id`,`ordem`);

--
-- Índices de tabela `regioes`
--
ALTER TABLE `regioes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ordem` (`ordem`);

--
-- Índices de tabela `tentativas_questoes`
--
ALTER TABLE `tentativas_questoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_usuario_questao` (`usuario_id`,`questao_id`),
  ADD KEY `fk_tentativas_questao` (`questao_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- Índices de tabela `usuario_conquistas`
--
ALTER TABLE `usuario_conquistas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuario_conquista` (`usuario_id`,`conquista_id`),
  ADD KEY `conquista_id` (`conquista_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `aulas`
--
ALTER TABLE `aulas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT de tabela `conquistas`
--
ALTER TABLE `conquistas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `exercicios`
--
ALTER TABLE `exercicios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT de tabela `missoes`
--
ALTER TABLE `missoes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `progresso`
--
ALTER TABLE `progresso`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de tabela `progresso_questoes`
--
ALTER TABLE `progresso_questoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de tabela `questoes`
--
ALTER TABLE `questoes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=339;

--
-- AUTO_INCREMENT de tabela `regioes`
--
ALTER TABLE `regioes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `tentativas_questoes`
--
ALTER TABLE `tentativas_questoes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `usuario_conquistas`
--
ALTER TABLE `usuario_conquistas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `aulas`
--
ALTER TABLE `aulas`
  ADD CONSTRAINT `aulas_ibfk_1` FOREIGN KEY (`regiao_id`) REFERENCES `regioes` (`id`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `exercicios`
--
ALTER TABLE `exercicios`
  ADD CONSTRAINT `exercicios_ibfk_1` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `missoes`
--
ALTER TABLE `missoes`
  ADD CONSTRAINT `missoes_ibfk_1` FOREIGN KEY (`regiao_id`) REFERENCES `regioes` (`id`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `progresso`
--
ALTER TABLE `progresso`
  ADD CONSTRAINT `progresso_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `progresso_ibfk_2` FOREIGN KEY (`exercicio_id`) REFERENCES `exercicios` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `progresso_ibfk_3` FOREIGN KEY (`missao_id`) REFERENCES `missoes` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `progresso_ibfk_4` FOREIGN KEY (`regiao_id`) REFERENCES `regioes` (`id`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `progresso_questoes`
--
ALTER TABLE `progresso_questoes`
  ADD CONSTRAINT `fk_progresso_questao_questao` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_progresso_questao_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `questoes`
--
ALTER TABLE `questoes`
  ADD CONSTRAINT `fk_questoes_aulas` FOREIGN KEY (`aula_id`) REFERENCES `aulas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `tentativas_questoes`
--
ALTER TABLE `tentativas_questoes`
  ADD CONSTRAINT `fk_tentativas_questao` FOREIGN KEY (`questao_id`) REFERENCES `questoes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tentativas_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `usuario_conquistas`
--
ALTER TABLE `usuario_conquistas`
  ADD CONSTRAINT `usuario_conquistas_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `usuario_conquistas_ibfk_2` FOREIGN KEY (`conquista_id`) REFERENCES `conquistas` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
