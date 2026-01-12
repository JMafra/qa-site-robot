language: pt-BR

*** Settings ***
Documentation        Cenários Página de Profissionais (/meu-doutor)
Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***

CN001 - Filtro por Nome com Resultados > Paciente Deslogado
    [Tags]    profissionais    regressao    smoke_site  
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com resultados
    Então consigo visualizar suas informações
    E consigo acessar a página com detalhes do profissional medico de teste automatizado

CN002 - Filtro por Nome com Resultados > Paciente Particular
    [Tags]    profissionais    regressao    
    Dado Esteja na area logado do site particular
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com resultados
    Então consigo visualizar suas informações
    E consigo acessar a página com detalhes do profissional medico de teste automatizado

CN003 - Filtro por Nome com Resultados > Paciente Yalo
    [Tags]    profissionais     regressao    
    Dado Esteja na area logado do site como yalo
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com resultados  
    Então consigo visualizar suas informações
    E consigo acessar a página com detalhes do profissional medico de teste automatizado

CN004 - Filtro por Nome sem Resultados > Paciente Deslogado
    [Tags]    profissionais    regressao   
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome sem resultados
    Então vejo uma mensagem de busca sem resultados

CN005 - Filtro por Nome sem Resultados > Paciente Particular
    [Tags]    profissionais    regressao    smoke_site   
    Dado Esteja na area logado do site particular
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome sem resultados
    Então vejo uma mensagem de busca sem resultados

CN006 - Filtro por Nome sem Resultados > Paciente Yalo
    [Tags]    profissionais     regressao    
    Dado Esteja na area logado do site como yalo
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome sem resultados  
    Então vejo uma mensagem de busca sem resultados

CN007 - Filtro por Nome com Erro > Paciente Deslogado
    [Tags]    profissionais    regressao   
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com caracteres especiais
    Então vejo uma mensagem de busca com erro

CN008 - Filtro por Nome com Erro > Paciente Particular
    [Tags]    profissionais    regressao    
    Dado Esteja na area logado do site particular
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com caracteres especiais
    Então vejo uma mensagem de busca com erro

CN009 - Filtro por Nome com Erro > Paciente Yalo
    [Tags]    profissionais     regressao    smoke_site    
    Dado Esteja na area logado do site como yalo
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por nome com caracteres especiais 
    Então vejo uma mensagem de busca com erro

CN010 - Filtro por Tipo de Atendimento com Resultados > Paciente Deslogado
    [Tags]    profissionais    regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento com resultados
    Então consigo acessar a página com detalhes do profissional adelia bentes

CN011 - Filtro por Tipo de Atendimento com Resultados > Paciente Particular
    [Tags]    profissionais    regressao    smoke_site
    Dado Esteja na area logado do site particular
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento com resultados
    Então consigo acessar a página com detalhes do profissional adelia bentes

CN012 - Filtro por Tipo de Atendimento com Resultados > Paciente Yalo
    [Tags]    profissionais     regressao
    Dado Esteja na area logado do site como yalo
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento com resultados  
    Então consigo acessar a página com detalhes do profissional adelia bentes

CN013 - Filtro por Tipo de Atendimento sem Resultados > Paciente Deslogado
    [Tags]    profissionais    regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento sem resultados
    Então vejo uma mensagem de busca sem resultados

CN014 - Filtro por Tipo de Atendimento sem Resultados > Paciente Particular
    [Tags]    profissionais    regressao
    Dado Esteja na area logado do site particular
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento sem resultados
    Então vejo uma mensagem de busca sem resultados

CN015 - Filtro por Tipo de Atendimento sem Resultados > Paciente Yalo
    [Tags]    profissionais     regressao    smoke_site
    Dado Esteja na area logado do site como yalo
    E acesso a página de profissionais
    Quando realizar a pesquisa do médico por tipo de atendimento sem resultados  
    Então vejo uma mensagem de busca sem resultados