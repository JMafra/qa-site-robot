language: pt-BR
*** Settings ***
Documentation        Cenários de Aquisição de Check-Up 

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
CN001: Compra de Check-up Particular com Sucesso
    [Tags]        checkup    smoke_site    regressao

    Dado Esteja na area logado do site particular
    Quando Realizar fluxo de compra de check-up particular
    Então Valido mensagem de compra concluída

CN002: Compra de Check-up Yalo com Sucesso
    [Tags]        checkup    smoke_site    regressao

    Dado Esteja na area logado do site como yalo
    Quando Realizar fluxo de compra de check-up yalo
    Então Valido mensagem de compra concluída
    
CN003: Compra de Check-up Particular sendo Paciente Yalo
    [Tags]        checkup    smoke_site    regressao

    Dado Esteja na area logado do site como yalo
    Quando Iniciar fluxo de compra de check-up particular sendo yalo
    Então Valido mensagem de desconto
    E Valido redirecionamento para seleção de novo pacote

CN004: Compra de Check-up Yalo sendo Paciente Particular
    [Tags]        checkup    smoke_site    regressao

    Dado Esteja na area logado do site particular
    Quando Iniciar fluxo de compra de check-up yalo sendo particular
    Então Valido mensagem de limitação da compra
    E Valido redirecionamento para seleção de novo pacote

# CN005: Compra de Check-up sendo Paciente Cuidarme

#     Dado Esteja na area logado do site como cuidarme
#     Quando Iniciar fluxo de compra de check-up particular sendo cuidarme
#     Então Valido mensagem de erro
#     E Valido a permanência na seleção de paciente