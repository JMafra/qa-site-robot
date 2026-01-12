language: pt-BR
*** Settings ***
Documentation        Cenário validação login

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
CN001: Realizar login com sucesso
    [Tags]    smoke_site    login    regressao
    Dado Esteja na tela de login
    Quando Inserir credenciais validas  
    Então devo validar mensagem na tela: Você está na Área do Paciente

CN002: Realizar login email invalido
    [Tags]    login    regressao
    Dado Esteja na tela de login
    Quando Inserir credenciais email invalido      
    Então Devo validar mensagem de login invalido: E-mail ou senha inválidos. Por favor tente novamente.

CN003: Realizar login senha invalido
    [Tags]    login    regressao  
    Dado Esteja na tela de login
    Quando Inserir credenciais senha invalida
    Então Devo validar mensagem de login invalido: E-mail ou senha inválidos. Por favor tente novamente.

CN004: Realizar login email em branco
    [Tags]    login    regressao
    Dado Esteja na tela de login
    Quando Inserir credenciais email em branco
    Então Devo validar mensagem de login invalido: Informe um e-mail para continuar

CN005: Realizar login senha limite caracteres
    [Tags]    login    regressao
    Dado Esteja na tela de login
    Quando Inserir credenciais limite caracteres
    Então Devo validar mensagem de senha invalida: A senha deve conter um mínimo de 5 caracteres



