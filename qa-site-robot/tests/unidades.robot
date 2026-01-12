language: pt-BR

*** Settings ***
Documentation    Cenário validação unidades /centrosmedicos
Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***

CN001 - Filtros > Paciente Deslogado
    [Tags]    unidades    regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de unidades
    Quando realizar a pesquisa por filtro
    Então consigo filtrar informação corretamente

CN002 - Filtros > Paciente Particular
    [Tags]    unidades    regressao
    Dado Esteja na area logado do site particular
    E acesso a página de unidades
    Quando realizar a pesquisa por filtro
    Então consigo filtrar informação corretamente

CN003 - Filtros > Paciente Yalo
    [Tags]    unidades    regressao 
    Dado Esteja na area logado do site como yalo
    E acesso a página de unidades
    Quando realizar a pesquisa por filtro
    Então consigo filtrar informação corretamente

CN004 - Pesquisa Unidade > Paciente Deslogado
    [Tags]    unidades    regressao
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo

CN005 - Pesquisa Unidade > Paciente Particular
    [Tags]    unidades    regressao
    Dado Esteja na area logado do site particular
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo

CN006 - Pesquisa Unidade > Paciente Yalo
    [Tags]    unidades    regressao
    Dado Esteja na area logado do site como yalo
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo

CN007 - Agendar Consulta > Paciente Deslogado
    [Tags]    unidades    regressao   smoke_site
    Dado acesse a home do site deslogado
    E a home deslogada é carregada
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo
    E posso iniciar o fluxo de agendamento
    E sou direcionado para a página de login

CN008 - Agendar Consulta > Paciente Particular
    [Tags]    unidades    regressao    smoke_site
    Dado Esteja na area logado do site particular
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo
    E posso iniciar o fluxo de agendamento
    E sou direcionado para a página de agendamento
    
CN009 - Agendar Consulta > Paciente Yalo
    [Tags]    unidades    regressao    smoke_site
    Dado Esteja na area logado do site como yalo
    E acesso a página de unidades
    Quando realizar a pesquisa da unidade
    Então consigo visualizar suas informações de acordo
    E posso iniciar o fluxo de agendamento
    E sou direcionado para a página de agendamento