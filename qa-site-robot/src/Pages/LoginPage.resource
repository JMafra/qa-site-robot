*** Settings ***
Documentation                Keywords referentes aos cenários de Login
Resource    ../utils/packpage.robot

*** Variables ***
${CAMPO_LOGIN}=             id=loginInput
${CAMPO_SENHA}=             id=senhaInput
${BTN_ENTRAR}=              id=loginBtn
${BTN_SAIR}=                id=button-sair
${MENSAGEM_ERRO_EMAIL}=     id=loginInput-helper-text
${MENSAGEM_ERRO_SENHA}=     id=senhaInput-helper-text

## Credenciais validas
&{CREDENCIAIS_VALIDAS}              
...    USUARIO_EMAIL=usuarioautomacaosite@drconsulta.com                
...    USUARIO_TELEFONE=11999445616 ...            
...    USUARIO_SENHA=teste123

&{CREDENCIAIS_VALIDAS_CUIDARME}     
...    USUARIO_EMAIL_CUIDARME=usuarioautomacaocuidarme@gmail.com        
...    USUARIO_SENHA_CUIDARME=teste123

&{CREDENCIAIS_VALIDAS_YALO}         
...    USUARIO_EMAIL_YALO=qa.yalo@gmail.com                             
...    USUARIO_SENHA_YALO=teste123

&{CREDENCIAIS_VALIDAS_YALO_ODONTO}         
...    USUARIO_EMAIL_YALO_ODONTO=qa.yaloodonto@gmail.com                        
...    USUARIO_SENHA_YALO_ODONTO=teste123
  
&{CREDENCIAIS_VALIDAS_SULAMERICA}         
...    USUARIO_EMAIL_SULAMERICA=qa.sulamerica@gmail.com                        
...    USUARIO_SENHA_SULAMERICA=teste123   

&{CREDENCIAIS_VALIDAS_INSIDER}         
...    USUARIO_CPF_INSIDER=98375943061                        
...    USUARIO_SENHA_INSIDER=teste123

&{CREDENCIAIS_INVALIDAS}            
...    EMAIL_INVALIDO=usuarioaut@drlta.com                              
...    SENHA_INVALIDA=te1234                    
...    SENHA_CARACTERES=tes

*** Keywords ***
# Inserir informações ${NOME_CAMPO}
#     [Arguments]    ${CAMPO}

#     IF    "${NOME_CAMPO}" == "login"
#         Clique Genérico    ${CAMPO_LOGIN}
#         Type Text    ${CAMPO_LOGIN}    ${CAMPO}    delay=${DELAY}
#     ELSE
#         Clique Genérico    ${CAMPO_SENHA}
#         Type Text    ${CAMPO_SENHA}    ${CAMPO}    delay=${DELAY}
#     END

Inserir informações
    [Arguments]    ${NOME_CAMPO}    ${CAMPO}

    ${ELEMENTO}    Set Variable If    '${NOME_CAMPO}' == 'login'    ${CAMPO_LOGIN}    ${CAMPO_SENHA}
    Clique Genérico    ${ELEMENTO}
    Type Text    ${ELEMENTO}    ${CAMPO}    delay=${DELAY}

Inserir credenciais ${TIPO_CREDENCIAIS}
    IF    "${TIPO_CREDENCIAIS}" == "validas"
        Inserir informações     login        ${CREDENCIAIS_VALIDAS}[USUARIO_EMAIL]
        Inserir informações     senha        ${CREDENCIAIS_VALIDAS}[USUARIO_SENHA]
        Clicar no elemento por texto     Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "validas cuidarme"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS_CUIDARME}[USUARIO_EMAIL_CUIDARME]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS_CUIDARME}[USUARIO_SENHA_CUIDARME]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "validas yalo"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS_YALO}[USUARIO_EMAIL_YALO]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS_YALO}[USUARIO_SENHA_YALO]
        Clicar no elemento por texto    Entrar
    
    ELSE IF    "${TIPO_CREDENCIAIS}" == "validas yalo odonto"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS_YALO_ODONTO}[USUARIO_EMAIL_YALO_ODONTO]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS_YALO_ODONTO}[USUARIO_SENHA_YALO_ODONTO]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "validas sulamerica"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS_SULAMERICA}[USUARIO_EMAIL_SULAMERICA]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS_SULAMERICA}[USUARIO_SENHA_SULAMERICA]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "validas insider"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS_INSIDER}[USUARIO_CPF_INSIDER]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS_INSIDER}[USUARIO_SENHA_INSIDER]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "email invalido"
        Inserir informações     login       ${CREDENCIAIS_INVALIDAS}[EMAIL_INVALIDO]
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS}[USUARIO_SENHA]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "senha invalida"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS}[USUARIO_EMAIL]
        Inserir informações     senha       ${CREDENCIAIS_INVALIDAS}[SENHA_INVALIDA]
        Clicar no elemento por texto    Entrar

    ELSE IF    "${TIPO_CREDENCIAIS}" == "email em branco"
        Inserir informações     login       ${EMPTY}
        Inserir informações     senha       ${CREDENCIAIS_VALIDAS}[USUARIO_SENHA]
        Clicar no elemento por texto    Entrar
        
    ELSE IF    "${TIPO_CREDENCIAIS}" == "limite caracteres"
        Inserir informações     login       ${CREDENCIAIS_VALIDAS}[USUARIO_EMAIL]
        Inserir informações     senha       ${CREDENCIAIS_INVALIDAS}[SENHA_CARACTERES]
        Clicar no elemento por texto    Entrar
    END

Validar mensagem ${TIPO}: ${MENSAGEM}
    IF    "${TIPO}" == "login invalido"
        Wait For Elements State    ${MENSAGEM_ERRO_EMAIL}    visible    timeout=${TIMEOUT}
        Get Text    ${MENSAGEM_ERRO_EMAIL}    contains    ${MENSAGEM}
        Take Screenshot
    ELSE
        Wait For Elements State    ${MENSAGEM_ERRO_SENHA}    visible    timeout=${TIMEOUT}
        Get Text    ${MENSAGEM_ERRO_SENHA}    contains    ${MENSAGEM}
        Take Screenshot
    END
Devo validar mensagem de ${TIPO}: ${MENSAGEM}
    Validar mensagem ${TIPO}: ${MENSAGEM}
