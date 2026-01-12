language: pt-BR
*** Settings ***
Documentation        Cenário cadastro do paciente

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***

CN001: Realizar cadastro valido
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro valido
    Então devo validar mensagem na tela: O que você gostaria de agendar?

CN002: Realizar cadastro cpf invalido
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro cpf invalido
    Então devo validar mensagem na tela: Número de CPF inválido, digite um CPF válido.

CN003: Realizar cadastro cpf em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro cpf em branco
    Então devo validar mensagem na tela: Informe o CPF para continuar
   
CN004: Realizar cadastro nome em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro nome em branco
    Então devo validar mensagem na tela: Preencha o nome para prosseguir!

CN005: Realizar cadastro campos inicias em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro campos inicias em branco
    Então devo validar mensagem na tela: Preencha o nome para prosseguir!
    E devo validar mensagem na tela: Informe o CPF para continuar

CN006: Realizar cadastro data aniversario em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro data aniversario em branco
    Então devo validar mensagem na tela: Data de nascimento invalida!

CN007: Realizar cadastro celular em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro celular em branco
    Então devo validar mensagem na tela: É necessário informar um celular

CN008: Realizar cadastro celular invalido
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro celular invalido
    Então devo validar mensagem na tela: Informe um celular válido

CN009: Realizar cadastro email em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro email em branco
    Então devo validar mensagem na tela: É necessário informar um e-mail.

CN010: Realizar cadastro email invalido
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro email invalido
    Então devo validar mensagem na tela: O e-mail informado é inválido.

CN011: Realizar cadastro senha em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro senha em branco
    Então devo validar mensagem na tela: Preencha a senha para prosseguir!
    E devo validar mensagem na tela: As senhas não são iguais!

CN012: Realizar cadastro repetir senha em branco
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro repetir senha em branco
    Então devo validar mensagem na tela: As senhas não são iguais!

CN013: Realizar cadastro senha limite de caracteres
    [Tags]    cadastro    regressao
    Dado Esteja na pagina de cadastro 
    Quando Preencher cadastro senha limite de caracteres
    Então devo validar mensagem na tela: Preencha uma senha com no mínimo 6 caracteres para prosseguir!
