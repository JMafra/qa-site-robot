*** Settings ***
Documentation                Keywords referentes ao fluxo de Assinatura Cartão Drc

Library     FakerLibrary    locale=pt_BR
# Library     XML
Resource    ../utils/packpage.robot

*** Variables ***
${BOTAO_PLANO_DRC_ANUAL}=               btnCartaoDrcAnual
${BOTAO_PLANO_COM_ODONTO}=              btnCartaoDrcComOdonto
${BOTAO_PLANO_SO_ODONTO}=               btnCartaoDrcSoOdonto
${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}=    btnCartaoDrcSemestral
${BOTAO_SAIR}=                          button-sair

#INFOS DE ENDEREÇO
${ICONE_ABRIR_SECAO_ENDERECO}     Abrir secao Endereço
${CAMPO_INPUT_CEP}=               id=inputCep
${CAMPO_INPUT_NUMERO}=            id=inputNumero
${CAMPO_INPUT_ENDERECO}=          id=inputEndereco    
${CAMPO_INPUT_COMPLEMENTO}=       id=inputComplemento

&{DADOS_ENDERECO}
...    CEP=04036000
...    NUMERO=130
...    ENDERECO=Rua Domingos de Morais - de 1862 a 2518 - lado par

#INFOS DE PAGAMENTO
${ICONE_ABRIR_SECAO_PAGAMENTO}    Abrir secao Pagamento
${CAMPO_INPUT_CARTAO_DRC}         id=inputNumeroCartao
${CAMPO_INPUT_VALIDADE_DRC}=      id=inputValidade
${CAMPO_INPUT_CVV}=               id=inputCvv
${CAMPO_INPUT_NOME_CARTAO}=       id=inputNomeCartao
${SELECT_NUMERO_PARCELAS}=        id=selectNumeroParcelas

${ACEITE_TERMOS}=                 //*[@id="__next"]/div/div/div[3]/label/span
${TEXTO_BOTAO_ASSINATURA}=        Iniciar Assinatura

${ELEMENTO_IMAGEM_ICONE_CHECK}=    css=img[alt="Logotipo do Dr. Consulta, com texto em branco e fundo azul claro"]
${ELEMENTO_TEXTO_SUCESSO}=         css=div[class*="sucesso_containerTitulo"]
${BOTAO_INSERIR_DEPENDENTES}       btnIncluirDependentesCartaoDrc
${ELEMENTO_SUCESSO_DEPENDENTE}=    css=#__next > div > div > div:nth-child(2) > h1
${HEADER_DRC_ALT}                  Logotipo do Dr. Consulta, com texto em branco e fundo azul claro

${CAMPOS_DEPENDENTES_NOME}                id=inputNome
${CAMPOS_DEPENDENTES_CPF}                 id=inputCpf
${CAMPOS_DEPENDENTES_TELEFONE}            id=inputTelefone
${CAMPOS_DEPENDENTES_EMAIL}               id=inputEmail
${CAMPOS_DEPENDENTES_DATA_NASCIMENTO}     id=inputDataNascimento
${CAMPOS_DEPENDENTES_GENERO}              id=selectGenero
${VALOR_CAMPO_GENERO_M}=                  css=option[value="M"]
${BOTAO_ADICIONAR_DEPENDENTE}=            id=btnAdicionarDependente
${BOTAO_ENVIAR_FORM_DEPENDENTE}=          id=btnEnviarDependentesCartaoDrc

${CAMPO_INSERI_CUPOM}    inputCupom
${BOTAO_APLICAR_CUPOM}    btnAplicarCupomCartaoDrc

&{VALORES_CUPOM}    
...    ANUAL_ODONTO_REAIS=R$ -25.00
...    ANUAL_ODONTO_PORCENTAGEM=-15.00%
...    ANUAL_REAIS=R$ -25.00
...    ANUAL_PORCENTAGEM=-23.00%
...    ODONTO_REAIS=R$ -20.00
...    ODONTO_PORCENTAGEM=-15.00%
...    UNIVERSAL=R$ -23.30

*** Keywords ***
Preencher informações de endereço
    [Arguments]    ${COMPLETO_SEM_CEP}=completo

    IF   "${COMPLETO_SEM_CEP}" == "sem cep"
        Clique Genérico    ${CAMPO_INPUT_ENDERECO}        
        Type text    ${CAMPO_INPUT_ENDERECO}    ${DADOS_ENDERECO}[ENDERECO]    clear=true
        
    ELSE
        Clique Genérico    ${CAMPO_INPUT_CEP}
        Type Text    ${CAMPO_INPUT_CEP}    ${DADOS_ENDERECO}[CEP]    delay=${DELAY}    
        Sleep    2s
        ${ENDERECO_AUTOMATICO}=    Browser.Evaluate JavaScript    ${CAMPO_INPUT_ENDERECO}    (element) => document.getElementById('inputEndereco').getAttribute('value')
        Should Be Equal    ${ENDERECO_AUTOMATICO}    ${DADOS_ENDERECO}[ENDERECO]
        Clique Genérico    ${CAMPO_INPUT_NUMERO}
        Type Text    ${CAMPO_INPUT_NUMERO}    ${DADOS_ENDERECO}[NUMERO]    delay=${DELAY}
    END

Realizar pagamento da assinatura do cartão
    [Arguments]    ${VALIDO_INVALIDO}=valido

    IF    "${VALIDO_INVALIDO}" == "com dados cartao incompleto"
        Clique Genérico      ${CAMPO_INPUT_CARTAO_DRC}
        Type Text            ${CAMPO_INPUT_CARTAO_DRC}         ${DADOS_CARTAO_ASSINATURA}[NUMERO_CARTAO]          delay=${DELAY}    clear=true

    ELSE IF    "${VALIDO_INVALIDO}" == "com numero cartão inválido"
        Clique Genérico      ${CAMPO_INPUT_CARTAO_DRC}
        Type Text            ${CAMPO_INPUT_CARTAO_DRC}         ${DADOS_CARTAO}[NUMERO_INVALIDO]        delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_VALIDADE_DRC}
        Type Text            ${CAMPO_INPUT_VALIDADE_DRC}       ${DADOS_CARTAO}[VALIDADE_CARTAO]        delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_CVV}
        Type Text            ${CAMPO_INPUT_CVV}                ${DADOS_CARTAO}[CVV_CARTAO]             delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_NOME_CARTAO}
        Type Text            ${CAMPO_INPUT_NOME_CARTAO}        ${DADOS_CARTAO}[NOME_CARTAO]            delay=${DELAY}
        Clique Genérico      ${SELECT_NUMERO_PARCELAS}
        Keyboard Key         press    ArrowDown
        Keyboard Key         press    Enter

    ELSE
        Clique Genérico      ${CAMPO_INPUT_CARTAO_DRC}
        Type Text            ${CAMPO_INPUT_CARTAO_DRC}         ${DADOS_CARTAO_ASSINATURA}[NUMERO_CARTAO]          delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_VALIDADE_DRC}
        Type Text            ${CAMPO_INPUT_VALIDADE_DRC}       ${DADOS_CARTAO_ASSINATURA}[VALIDADE_CARTAO]        delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_CVV}
        Type Text            ${CAMPO_INPUT_CVV}                ${DADOS_CARTAO_ASSINATURA}[CVV_CARTAO]             delay=${DELAY}
        Clique Genérico      ${CAMPO_INPUT_NOME_CARTAO}
        Type Text            ${CAMPO_INPUT_NOME_CARTAO}        ${DADOS_CARTAO_ASSINATURA}[NOME_CARTAO]            delay=${DELAY}
        Clique Genérico      ${SELECT_NUMERO_PARCELAS}
        Keyboard Key         press    ArrowDown
        Keyboard Key         press    Enter
    END

Realizar assinatura cartão drc ${PERIODO_COM_TIPO_ASSINATURA}

    IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "anual com odonto"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Anual
        Aguardar network ficar ocioso             7s    
        Clicar no elemento por id                 ${BOTAO_PLANO_COM_ODONTO}
        Validar texto na tela                     ${NOME_PACIENTE}
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço         
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão 
        Aguardar network ficar ocioso             ${TIMEOUT}
        Clicar no elemento por xpath              ${ACEITE_TERMOS} 
        Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}
        Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "anual sem odonto"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Anual
        Aguardar network ficar ocioso             7s    
        Clicar no elemento por id                 ${BOTAO_PLANO_DRC_ANUAL}
        Validar texto na tela                     ${NOME_PACIENTE}        
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão 
        Aguardar network ficar ocioso             ${TIMEOUT}
        Clicar no elemento por xpath              ${ACEITE_TERMOS}  
        Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}              
        Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "so odontologia"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Anual
        Aguardar network ficar ocioso             7s    
        Clicar no elemento por id                 ${BOTAO_PLANO_SO_ODONTO}
        Validar texto na tela                     ${NOME_PACIENTE}        
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão 
        Aguardar network ficar ocioso             ${TIMEOUT}
        Clicar no elemento por xpath              ${ACEITE_TERMOS}   
        Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}             
        Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "semestral sem odonto"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Semestral
        Aguardar network ficar ocioso             7s    
        Clicar no elemento por id                 ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}
        Validar texto na tela                     ${NOME_PACIENTE}        
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão 
        Aguardar network ficar ocioso             ${TIMEOUT}
        Clicar no elemento por xpath              ${ACEITE_TERMOS}        
        Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}        
        Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "com endereco sem informar cep"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Semestral
        Aguardar network ficar ocioso             7s    
        Clicar no elemento por id                 ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}
        Validar texto na tela                     ${NOME_PACIENTE}        
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço         sem cep
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Validar texto na tela                     Informações incompletas
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "com dados cartao incompleto"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                         Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto                  Semestral
        Aguardar network ficar ocioso                 7s    
        Clicar no elemento por id                     ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}
        Validar texto na tela                         ${NOME_PACIENTE}        
        Clicar no elemento por aria label             ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço
        Clicar no elemento por aria label             ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão    ${PERIODO_COM_TIPO_ASSINATURA}
        Validar texto na tela                         Informações incompletas  
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "com numero cartão inválido"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                         Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto                  Semestral
        Clicar no elemento por id                     ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}
        Validar texto na tela                         ${NOME_PACIENTE}
        Clicar no elemento por aria label             ${ICONE_ABRIR_SECAO_ENDERECO}
        Preencher informações de endereço
        Clicar no elemento por aria label             ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão    ${PERIODO_COM_TIPO_ASSINATURA}
        Validar texto na tela                         Confira todos os dígitos do seu cartão
        
    ELSE IF    "${PERIODO_COM_TIPO_ASSINATURA}" == "anual yalo ativo"

        Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
        Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
        Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
        Validar texto na tela                     Benefícios e descontos em saúde para você e para quem você mais ama
        Clicar no elemento por texto              Anual
        Clicar no elemento por id                 ${BOTAO_PLANO_DRC_ANUAL}
        Validar texto na tela                     ${PACIENTE}[YALO]  
        Clicar no elemento por aria label         ${ICONE_ABRIR_SECAO_PAGAMENTO}
        Realizar pagamento da assinatura do cartão 
        Aguardar network ficar ocioso             ${TIMEOUT}
        Clicar no elemento por xpath              ${ACEITE_TERMOS}
        Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}
        Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}
    
    END

Realizar compra com cupom ${NOME_CUPOM} com desconto em ${PORCENTAGEM_REAIS}

    ${CLIQUE_PERIODO_PLANO}    Set Variable If    '${NOME_CUPOM}' == 'semestral cupom invalido'    Semestral    Anual
    ${PLANO_CUPOM_DESCONTO}    Set Variable If    '${NOME_CUPOM}' == 'semestral cupom invalido'    AnualOdoAutDRC    AnualOdoAutDRC
    ${PLANO_SELECIONAR}    Set Variable If    '${NOME_CUPOM}' == 'semestral cupom invalido'    ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}    ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}
    ${MENSGEM_VALIDACAO_CUPOM}    Set Variable If    '${NOME_CUPOM}' == 'semestral cupom invalido'    Esse cupom é inválido    Cupom aplicado

    ${PLANO_CUPOM_DESCONTO}    Set Variable If    
    ...    '${PORCENTAGEM_REAIS}' == 'R$' and '${NOME_CUPOM}' == 'anual com odonto'    ANODRC_ODONTR$
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'anual com odonto'    ANODRC_ODONT%
    ...    '${PORCENTAGEM_REAIS}' == 'R$' and '${NOME_CUPOM}' == 'anual sem odonto'    ANODRC_R$
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'anual sem odonto'    ANODRC_%
    ...    '${PORCENTAGEM_REAIS}' == 'R$' and '${NOME_CUPOM}' == 'so odontologia'    ANOODONT_DRCR$
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'so odontologia'    ANOODONTO_DRC%
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'cupom universal'    DRCUNIVERSALAU

    ${VALOR_CUPOM_COMPARAR}    Set Variable If    
    ...    '${PORCENTAGEM_REAIS}' == 'R$'and '${NOME_CUPOM}' == 'anual com odonto'    ${VALORES_CUPOM}[ANUAL_ODONTO_REAIS]
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'anual com odonto'    ${VALORES_CUPOM}[ANUAL_ODONTO_PORCENTAGEM]
    ...    '${PORCENTAGEM_REAIS}' == 'R$' and '${NOME_CUPOM}' == 'anual sem odonto'    ${VALORES_CUPOM}[ANUAL_REAIS]
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'anual sem odonto'    ${VALORES_CUPOM}[ANUAL_PORCENTAGEM]
    ...    '${PORCENTAGEM_REAIS}' == 'R$' and '${NOME_CUPOM}' == 'so odontologia'    ${VALORES_CUPOM}[ODONTO_REAIS]
    ...    '${PORCENTAGEM_REAIS}' == '%' and '${NOME_CUPOM}' == 'so odontologia'    ${VALORES_CUPOM}[ODONTO_PORCENTAGEM]

    ${PLANO_SELECIONAR}    Set Variable If    '${NOME_CUPOM}' == 'anual com odonto'    ${BOTAO_PLANO_COM_ODONTO}
    ...    '${NOME_CUPOM}' == 'anual sem odonto'    ${BOTAO_PLANO_DRC_ANUAL}
    ...    '${NOME_CUPOM}' == 'so odontologia'    ${BOTAO_PLANO_SO_ODONTO}
    ...    '${NOME_CUPOM}' == 'semestral cupom invalido'    ${BOTAO_PLANO_SEMESTRAL_SEM_ODONTO}

    Wait For Condition    Text    id=${BOTAO_SAIR}   contains    Sair
    Clicar no elemento por propriedade alt    ${HEADER_DRC_ALT}
    Clicar no elemento por xpath              ${BOTAO_ASSINATURA}
    Validar texto na tela    Benefícios e descontos em saúde para você e para quem você mais ama
    Clicar no elemento por texto    ${CLIQUE_PERIODO_PLANO} 
    Aguardar network ficar ocioso    7s
    Clicar no elemento por id    ${PLANO_SELECIONAR}
    Validar texto na tela    ${NOME_PACIENTE}
    Clicar no elemento por aria label    ${ICONE_ABRIR_SECAO_ENDERECO}
    Preencher informações de endereço
    Clicar no elemento por aria label    ${ICONE_ABRIR_SECAO_PAGAMENTO}
    Clicar no elemento por id    ${CAMPO_INSERI_CUPOM}
    Fill Text    id=${CAMPO_INSERI_CUPOM}    ${PLANO_CUPOM_DESCONTO}
    Clicar no elemento por id    ${BOTAO_APLICAR_CUPOM}

    Validar texto na tela    ${MENSGEM_VALIDACAO_CUPOM}

    Realizar pagamento da assinatura do cartão 
    Aguardar network ficar ocioso    ${TIMEOUT}
    Clicar no elemento por xpath              ${ACEITE_TERMOS} 
    Validar texto na tela                     ${TEXTO_BOTAO_ASSINATURA}               
    Clicar no elemento por texto              ${TEXTO_BOTAO_ASSINATURA}

Inserir dependentes no plano de assinatura
    [Arguments]    ${SUCESSO_INSUCESSO}=sucesso    
    
    ${NOME_DEPENDENTE}       FakerLibrary.Name Male
    ${NOME_DEPENDENTE}       Remove String    ${NOME_DEPENDENTE}    .    Dr
    ${CPF_DEPENDENTE}        FakerLibrary.cpf
    ${CPF_DEPENDENTE}        Remove String    ${CPF_DEPENDENTE}     .     -    
    ${ANIVERSARIO}           FakerLibrary.Date Of Birth    minimum_age=18    maximum_age=70
    ${ANIVERSARIO}           Convert Date    ${ANIVERSARIO} 00:00:00.000    result_format=%d%m%Y
    ${EMAIL}                 FakerLibrary.Free Email
    ${CELULAR}               Numerify    text=%%9########
    
    IF     "${SUCESSO_INSUCESSO}" == "sucesso"
        
        Aguardar network ficar ocioso    7s
        Clicar no elemento por id    ${BOTAO_INSERIR_DEPENDENTES}
        Validar texto na tela    Inclusão de dependentes
        Clique Genérico          ${CAMPOS_DEPENDENTES_NOME}
        Type Text                ${CAMPOS_DEPENDENTES_NOME}                  ${NOME_DEPENDENTE}    delay=${DELAY}
        Clique Genérico          ${CAMPOS_DEPENDENTES_CPF}
        Type Text                ${CAMPOS_DEPENDENTES_CPF}                   ${CPF_DEPENDENTE}     delay=${DELAY}
        Clique Genérico          ${CAMPOS_DEPENDENTES_TELEFONE}
        Type Text                ${CAMPOS_DEPENDENTES_TELEFONE}              ${CELULAR}            delay=${DELAY}
        Clique Genérico          ${CAMPOS_DEPENDENTES_EMAIL}
        Type Text                ${CAMPOS_DEPENDENTES_EMAIL}                 ${EMAIL}              delay=${DELAY}
        Clique Genérico          ${CAMPOS_DEPENDENTES_DATA_NASCIMENTO}
        Type Text                ${CAMPOS_DEPENDENTES_DATA_NASCIMENTO}       ${ANIVERSARIO}        delay=${DELAY}
        Clique Genérico          ${CAMPOS_DEPENDENTES_GENERO}
        Keyboard Key             press    ArrowDown
        Keyboard Key             press    Enter
        Clique Genérico          ${BOTAO_ADICIONAR_DEPENDENTE}
        Clique Genérico          ${BOTAO_ENVIAR_FORM_DEPENDENTE}
    ELSE
        Log    Precisa implementar cenário de insucesso caso haja cenários para validar.
    END

Devo validar texto na tela de assinatura: ${MENSAGEM_NA_TELA_CARTAO}

    IF    "${MENSAGEM_NA_TELA_CARTAO}" == "A sua assinatura está sendo processada!"        
        Wait For Elements State    xpath=//*[contains(text(),"${MENSAGEM_NA_TELA_CARTAO}")]    attached     timeout=120 seconds
        Wait For Elements State    ${ELEMENTO_IMAGEM_ICONE_CHECK}        visible      timeout=120 seconds
        Browser.Get Text           ${ELEMENTO_TEXTO_SUCESSO}             contains     ${MENSAGEM_NA_TELA_CARTAO}
        Wait For Elements State    ${ELEMENTO_TEXTO_SUCESSO}             attached     timeout=120 seconds
    
    ELSE
        Wait For Elements State    ${ELEMENTO_SUCESSO_DEPENDENTE}        visible    timeout=120 seconds
        Wait For Elements State    ${ELEMENTO_SUCESSO_DEPENDENTE}        visible    timeout=120 seconds
        Browser.Get Text           ${ELEMENTO_SUCESSO_DEPENDENTE}        contains     ${MENSAGEM_NA_TELA_CARTAO}
        Take Screenshot
        Take Screenshot            selector=${ELEMENTO_SUCESSO_DEPENDENTE}

    END

Devo inserir dependente com ${SUCESSO_INSUCESSO}
    
    IF    "${SUCESSO_INSUCESSO}" == "sucesso"
        Inserir dependentes no plano de assinatura
    END