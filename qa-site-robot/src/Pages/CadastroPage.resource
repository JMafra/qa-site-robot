*** Settings ***
Documentation                Keywords referentes aos cenários de cadastro
Resource    ../utils/packpage.robot

*** Settings ***
Library     FakerLibrary    locale=pt_BR
Library     DateTime

*** Variables ***
${BTN_REGISTRAR}=           submitRegister
${CAMPO_NOME}=              xpath=//input[@name="name"]
${CAMPO_CPF}=               xpath=//input[@name="cpf"]
${CAMPO_ANIVERSARIO}=       xpath=//input[@name="birthDate"]
${CAMPO_CELULAR}=           xpath=//input[@name="cellphone"]
${CAMPO_EMAIL}=             xpath=//input[@name="email"]
${DROPDOWN_GENERO}=         id=genderSelect
${SELECT_GENERO_M}=         xpath=//li[@data-value="M"]
${SELECT_GENERO_F}=         xpath=//li[@data-value="F"]
${CAMPO_SENHA}=             xpath=//input[@name="password"]
${REPETIR_SENHA}=           id=repitirSenhaInput
${TERMO_USO}=               id=idTermosDeDeUso
${POLITICA_PRIVACIDADE}     id=idPoliticaDePrivacidade

##
${CPF_CADASTRADO}=          10712997008

*** Keywords ***
Inserir ${INFO} no campo
    [Arguments]    ${INFO_INSERIR}
    ${ELEMENTOS}    Create Dictionary    nome=${CAMPO_NOME}    
    ...    cpf=${CAMPO_CPF}    
    ...    celular=${CAMPO_CELULAR}    
    ...    email=${CAMPO_EMAIL}    
    ...    data aniversario=${CAMPO_ANIVERSARIO}    
    ...    genero=${DROPDOWN_GENERO}    
    ...    senha=${CAMPO_SENHA}    
    ...    repetir senha=${REPETIR_SENHA}
    
    ${ELEMENTO}    Set Variable    ${ELEMENTOS["${INFO}"]}
    Clique Genérico    ${ELEMENTO}
    Run Keyword If    "${INFO}" == "genero"    Clique Genérico    ${SELECT_GENERO_M}    
    ...    ELSE    Type Text    ${ELEMENTO}    ${INFO_INSERIR}    delay=${DELAY}

Preencher cadastro ${VALIDO_INVALIDO}

    ${NOME_PACIENTE}       FakerLibrary.Name Male
    ${NOME_PACIENTE}       Remove String    ${NOME_PACIENTE}    .    Dr    Sr    " "    
    Set Global Variable    ${NOME_PACIENTE}

 #  ${CPF_PACIENTE}        FakerLibrary.cpf
    ${CPF_PACIENTE}        Remove String    ${CPF_PACIENTE}    .     -
    Set Global Variable    ${CPF_PACIENTE}
    
    ${ANIVERSARIO}         FakerLibrary.Date Of Birth    minimum_age=18    maximum_age=70
    ${ANIVERSARIO}         Convert Date    ${ANIVERSARIO} 00:00:00.000    result_format=%d%m%Y
    ${EMAIL}               FakerLibrary.Email
    ${CELULAR}             Numerify    text=%%9########
    ${SENHA}               FakerLibrary.Password

    IF    "${VALIDO_INVALIDO}" == "valido"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Aceitar politica de privacidade
        Aceitar termos de uso
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "cpf invalido"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo     123.654
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "cpf cadastrado"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_CADASTRADO}
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "cpf em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "nome em branco"
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "campos inicias em branco"
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "data aniversario em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Scroll To Element    ${CAMPO_EMAIL}

    ELSE IF    "${VALIDO_INVALIDO}" == "celular em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Scroll To Element    ${CAMPO_CELULAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "celular invalido"
        ${CELULAR_INVALIDO}    Numerify    text=%%######

        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR_INVALIDO}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Scroll To Element    ${CAMPO_CELULAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "email em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Scroll To Element    ${CAMPO_EMAIL}

    ELSE IF    "${VALIDO_INVALIDO}" == "email invalido"
        ${EMAIL_INVALIDO}    FakerLibrary.Name

        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL_INVALIDO}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Scroll To Element    ${CAMPO_EMAIL}

    ELSE IF    "${VALIDO_INVALIDO}" == "senha em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir repetir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "repetir senha em branco"
        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA}
        Clicar no elemento por id    ${BTN_REGISTRAR}

    ELSE IF    "${VALIDO_INVALIDO}" == "senha limite de caracteres"
        ${SENHA_LIMITE_CARACTERES}    Numerify    text=%%##

        Inserir nome no campo    ${NOME_PACIENTE}
        Inserir cpf no campo    ${CPF_PACIENTE}
        Clicar no elemento por id    ${BTN_REGISTRAR}
        Inserir data aniversario no campo    ${ANIVERSARIO}
        Inserir celular no campo    ${CELULAR}
        Inserir email no campo    ${EMAIL}
        Inserir genero no campo    ""
        Inserir senha no campo    ${SENHA_LIMITE_CARACTERES}
        Clicar no elemento por id    ${BTN_REGISTRAR}
    END

Aceitar ${TERMO_POLITICA}
    IF    "${TERMO_POLITICA}" == "termos de uso"
        Clique Genérico    ${TERMO_USO}
    ELSE IF    "${TERMO_POLITICA}" == "politica de privacidade"
        Clique Genérico    ${POLITICA_PRIVACIDADE}
    END

### Dado

Esteja na pagina de cadastro
    Abrir navegador
    Acessar o site    cadastro
    Validar texto na tela    Cadastre seus dados
    # Clicar no elemento por texto    Aceitar
