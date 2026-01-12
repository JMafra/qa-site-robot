language: pt-BR
*** Settings ***
Documentation        Cenários assinatura do CartãO DrC B2C

Resource         ../src/utils/packpage.robot
Test Teardown    Finalizar sessão

*** Test Cases ***
CN001: Adesão - Cartão Anual - Sucesso
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc anual sem odonto
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN002: Adesão - Cartão Anual Com Dependente - Sucesso
    [Tags]    smoke_site    regressao    cartao      

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc anual sem odonto
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!
    E Devo inserir dependente com sucesso
    E Devo validar texto na tela de assinatura: As informações dos seus dependentes foram enviadas

CN003: Adesão - Cartão Anual Com Odontologia - Sucesso
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc anual com odonto
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN004: Adesão - Cartão Anual Só Odontologia - Sucesso
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc so odontologia
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN005: Adesão - Cartão Semestral - Sucesso
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc semestral sem odonto
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

# CN006: Adesão - Cartão Semestral já possuindo Cartão - Insucesso
#     [Tags]    smoke_site    cartao

#     Dado Esteja na area logado do site como yalo
#     Quando Realizar assinatura cartão drc anual yalo ativo
#     Então Devo validar mensagem na tela: Tivemos dificuldade de validar seu pagamento. Tente mais tarde por favor

CN007: Adesão - Cartão Semestral - CEP não preenchido
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc com endereco sem informar cep
    Então Devo validar mensagem na tela: Informações incompletas

CN008: Adesão - Cartão Anual - Pagamento não preenchido
    [Tags]    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc com dados cartao incompleto
    Então Devo validar mensagem na tela: Informações incompletas

CN009: Adesão - Cartão Anual - Pagamento com numero cartão inválido
    [Tags]    smoke_site    regressao    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar assinatura cartão drc com numero cartão inválido
    Então Devo validar mensagem na tela: Confira todos os dígitos do seu cartão

CN010: Adesão - Cartão anual com odonto - Cupom desconto em R$
    [Tags]    smoke_site    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom anual com odonto com desconto em R$
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN011: Adesão - Cartão anual com odonto - Cupom desconto em %
    [Tags]    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom anual com odonto com desconto em %
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN012: Adesão - Cartão anual sem odonto - Cupom desconto em R$
    [Tags]    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom anual sem odonto com desconto em R$
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN013: Adesão - Cartão anual sem odonto - Cupom desconto em %
    [Tags]    smoke_site    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom anual sem odonto com desconto em %
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN014: Adesão - Cartão Anual so odontologia - Cupom desconto em R$
    [Tags]    smoke_site    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom so odontologia com desconto em R$
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN015: Adesão - Cartão Anual so odontologia - Cupom desconto em %
    [Tags]    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom so odontologia com desconto em %
    Então Devo validar texto na tela de assinatura: A sua assinatura está sendo processada!

CN016: Adesão - Cartão Semestral - Cupom desconto plano invalido
    [Tags]    smoke_site    regressao    cupom    cartao

    Dado Esteja na pagina de cadastro 
    E Preencher cadastro valido
    Quando Realizar compra com cupom semestral cupom invalido com desconto em %
    Então Devo validar mensagem na tela: Tivemos dificuldade de validar seu pagamento. Tente mais tarde por favor






