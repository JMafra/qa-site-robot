*** Settings ***
Library     FakerLibrary    locale=pt_BR
Library     DateTime
Documentation                Keywords referentes aos funis de agendamento
Resource    ../utils/packpage.robot

*** Variables ***
&{ID_PROFISSIONAL} 
...    PRESENCIAL=105552
...    ONLINE=106251
...    ODONTO=104935

${CAMPO_CONSULTA_PRESENCIAL}=       id=cta-consultas
${CAMPO_CONSULTA_ONLINE}=           id=cta-telemed
${CAMPO_EXAMES}=                    id=cta-exames
${CAMPO_DENTISTA}=                  id=cta-odontologia
${CAMPO_SELECIONE_OPCAO}=           id=select-address-dropdown
${BOTAO_PROXIMA_PAGINA}=            id=modal-next
${CAMPO_ESPECIALIDADE}=             id=specialty-autocomplete
${METODO_PAGAMENTO_CREDITO}=        id=component-radio-container-1
${METODO_PAGAMENTO_UNIDADE}=        id=component-radio-container-3
${METODO_PAGAMENTO_CONVENIO}=       id=component-radio-1
${METODO_PAGAMENTO_PIX}=            id=component-radio-container-2
${SELECIONAR_DATA_DIA_SEGUINTE}=    id=second-date-trigger
${CAMPO_INSERIR_CEP}=               xpath=//*[@placeholder="Coloque seu CEP"]
${CEP}                              01010000
${OPCAO_SAO_PAULO_EXAMES}=          //*[@data-testid="sao-paulo-sp"]
${BOTAO_AGENDAR_ODONTO}             //*[@data-testid="ancoraRedirectFunil"]
${BOTAO_AGENDAR_AGORA_ODONTO}=      id=agendarAgoraBtn-0
${CAMPO_UNIDADE_ODONTO}=            xpath=//*[@aria-haspopup="listbox"]
${BOTAO_CONFIRMAR}=                 id=btn-confirmar
${HORARIO_AGENDAMENTO_EXAME}=       xpath=/html/body/div[2]/div/div[2]/div/div[1]/div[3]/div/div[2]

${QRCODE}                           //*[@class='imagemPix_processamento__px0Hq']

## CHECKUP
${CAMPO_CHECKUP}=                   id=cta-checkups
${CAMPO_PACOTE}=                    id=checkup-autocomplete
${MODAL_AVISO}=                     xpath=//div[@class='swal2-html-container paraQuemAgendar_modalText____nXd']

&{PACOTE}
...    ROTINA_PARTICULAR=CHECK-UP DE ROTINA
...    ROTINA_YALO=CHECK-UP DE ROTINA CARTÃO DRC

## PACIENTE DE TESTE
&{PACIENTE}
...    PARTICULAR=Robot automacoes site
...    YALO=Robot automacoes site yalo
...    YALO_ODONTO=Robot automacoes site yalo odonto

# CAMPOS FORMS CARTÃO DE CREDITO FUNIS
${CAMPO_NUMERO_CARTAO}=             id=card-number
${CAMPO_VALIDADE_CARTAO}=           id=card-validity
${CAMPO_CVV_CARTAO}=                id=card-security-code
${CAMPO_NOME_CARTAO}=               id=card-name
${CAMPO_PARCELAS}=                  xpath=//*[@role="combobox"][text()="Número de parcelas"]
${OPCAO_PAGAMENTO_AVISTA}=          xpath=//*[@role="option"][@data-value="1"]

# CAMPOS FORMS CARTÃO DE CREDITO CHECKUP
${CAMPO_NUMERO_CARTAO_CHECKUP}=             id=numero-cartao
${CAMPO_VALIDADE_CARTAO_CHECKUP}=           id=validade-cartao
${CAMPO_CVV_CARTAO_CHECKUP}=                id=card-security-code
${CAMPO_NOME_CARTAO_CHECKUP}=               id=nome-cartao

## INFOS CARTÃO DE CRÉDITO
&{DADOS_CARTAO} 
...    NUMERO_CARTAO=4111111111111111
...    NUMERO_INVALIDO=4111123442311223
...    VALIDADE_CARTAO=03/30
...    CVV_CARTAO=737
...    NOME_CARTAO=Teste Cartao Site

&{DADOS_CARTAO_ASSINATURA} 
...    NUMERO_CARTAO=4000000000000010
...    VALIDADE_CARTAO=11/28
...    CVV_CARTAO=3333
...    NOME_CARTAO=Teste Cartao Assinatura

&{MENSAGENS}
...    CONSULTA_MARCADA=Agendamento confirmado
...    EXAME_MARCADO=Agendamento confirmado
...    CONSULTA_REAGENDADA=Agendamento confirmado
...    EXAME_REAGENDADO=Agendamento confirmado
...    CONSULTA_CANCELADA=Consulta cancelada
...    COMPRA_CONCLUIDA=Check-up adquirido
...    DESCONTO=Você possui desconto nesse check-up. Selecione novamente o produto para garantir o seu desconto.
...    LIMITACAO_COMPRA=Check-up e preço disponível somente para pacientes com Cartão dr.consulta
...    ERRO=Não é possível continuar. Agende individualmente as consultas e exames.
...    CARTAO_INVALIDO=Digite um número de cartão válido
...    NAO_AGENDAVEL=Este produto não necessita de agendamento

## MENU
${MENU_HAMBURGUER}=                 xpath=//*[@aria-label="open drawer"]

## CANCELAMENTOS
${HAMBURGUER_MEUS_AGENDAMENTOS}=        header-meus-agendamentos
${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}=    my-schedules-btn
${BOTAO_SAIBA_MAIS_AGENDA}=             know-more-btn
${BOTAO_O_QUE_DESEJA}=                  xpath=(//*[@id="page-wrapper"]//p[contains(text(), 'O que deseja')])[2]
${CAMPO_CANCELAMENTO}=                  cancelamento-desktop
${CAMPO_MOTIVO_CANCELAMENTO}=           demo-simple-select-outlined
${BOTAO_CONFIRMAR_CANCELAMENTO}=        cancelation-workflow

## REAGENDAMENTOS
${CAMPO_REAGENDAMENTO}=                 reagendamento-desktop

*** Keywords ***
Clicar no agendamento
    [Arguments]    ${CONSULTA_EXAME_TELEMED}

    ${CAMPO}=    Set Variable If
    ...    "${CONSULTA_EXAME_TELEMED}" == "Consulta presencial"    ${CAMPO_CONSULTA_PRESENCIAL}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Consulta online"        ${CAMPO_CONSULTA_ONLINE}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Exames"                 ${CAMPO_EXAMES}
    ...    "${CONSULTA_EXAME_TELEMED}" == "Odontologia"            ${CAMPO_DENTISTA}
    ...    ${EMPTY}

    IF    '${CAMPO}' != '${EMPTY}'
        Clique Genérico    ${CAMPO}
    ELSE
        Fail    Opção de consulta/exame inválida: ${CONSULTA_EXAME_TELEMED}
    END

Selecionar cidade do agendamento
    [Arguments]    ${ONDE_REALIZAR}    

    Clique Genérico          ${CAMPO_SELECIONE_OPCAO}
    Clique Genérico          xpath=//*[@data-value="${ONDE_REALIZAR}"]
    Clique Genérico          ${BOTAO_PROXIMA_PAGINA}
    Validar texto na tela    Qual especialidade você precisa? 

Selecionar especialidade
    [Arguments]    ${ESPECIALIDADE}

    Clique Genérico    ${CAMPO_ESPECIALIDADE}
    Type Text    ${CAMPO_ESPECIALIDADE}    ${ESPECIALIDADE}    delay=${DELAY}
    Keyboard Key    press    ArrowDown
    Keyboard Key    press    Enter

Selecionar data com dia seguinte
    Clique Genérico    ${SELECIONAR_DATA_DIA_SEGUINTE}

Selecionar unidade
    [Arguments]    ${UNIDADE}    ${CLICAR_PROXIMA_PAGINA_SN}=Nao

    IF    "${CLICAR_PROXIMA_PAGINA_SN}" != "Nao"
        Clique Genérico    xpath=(//h4[contains(.,'${UNIDADE}')])[1]
        Clique Genérico    ${BOTAO_PROXIMA_PAGINA}
    
    ELSE
        Clique Genérico    xpath=(//h4[contains(.,'${UNIDADE}')])[1]    
    END    

Selecionar slot do medico
    [Arguments]    ${NOME_MEDICO}        ${CLICAR_BOTAO_PROXIMA_PAGINA}=Sim
    
    ${DATA_ATUAL}=    Get Current Date    increment=1 days    result_format=%d%m%Y
   
    IF    "${NOME_MEDICO}" == "teste automatizdo"
        IF    "${CLICAR_BOTAO_PROXIMA_PAGINA}" == "Sim"
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[PRESENCIAL]-${DATA_ATUAL}"]//div)[1]
            Clique Genérico    ${BOTAO_PROXIMA_PAGINA}            
        ELSE
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[PRESENCIAL]-${DATA_ATUAL}"]//div)[1]
        END
        
    ELSE IF    "${NOME_MEDICO}" == "amadeu sudario"      
        ${DATA_ATUAL_ONLINE}=    Get Current Date    increment=1 days    result_format=%d%m%Y 
        
        IF    "${CLICAR_BOTAO_PROXIMA_PAGINA}" == "Sim"
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[ONLINE]-${DATA_ATUAL_ONLINE}"]//div)[1]
            Clique Genérico    ${BOTAO_PROXIMA_PAGINA}           
        ELSE
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[ONLINE]-${DATA_ATUAL_ONLINE}"]//div)[1]
        END                
        
    ELSE IF    "${NOME_MEDICO}" == "erica cristina"       
        IF    "${CLICAR_BOTAO_PROXIMA_PAGINA}" == "Sim"
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[ODONTO]-${DATA_ATUAL}"]//div)[1]    90 seconds
            Clique Genérico    ${BOTAO_PROXIMA_PAGINA}        
        ELSE
            Clique Genérico    xpath=(//div[@id="time-slider-${ID_PROFISSIONAL}[ODONTO]-${DATA_ATUAL}"]//div)[1]    90 seconds
        END  
    END

Selecionar quem sera atendido: ${NOME_PACIENTE_ATENDIDO}
    [Arguments]        ${CLICAR_PROXIMA_PAGINA_SN}=Nao

    IF    "${CLICAR_PROXIMA_PAGINA_SN}" != "Nao"
        IF    "${NOME_PACIENTE_ATENDIDO}" == "Robot automacoes site yalo"
            Clicar no elemento por texto    ${PACIENTE}[YALO]
            Clique Genérico                 ${BOTAO_PROXIMA_PAGINA}

        ELSE IF    "${NOME_PACIENTE_ATENDIDO}" == "Robot automacoes site yalo odonto"
            Clicar no elemento por texto    ${PACIENTE}[YALO_ODONTO]
            Clique Genérico                 ${BOTAO_PROXIMA_PAGINA}
            
        ELSE IF    "${NOME_PACIENTE_ATENDIDO}" == "Robot automacoes site"        
            Clicar no elemento por texto    ${PACIENTE}[PARTICULAR]
            Clique Genérico                 ${BOTAO_PROXIMA_PAGINA}
        END
    
    ELSE IF    "${CLICAR_PROXIMA_PAGINA_SN}" == "Nao" 
        IF    "${NOME_PACIENTE_ATENDIDO}" == "Robot automacoes site yalo"
            Clicar no elemento por texto    ${PACIENTE}[YALO]
            
        ELSE IF    "${NOME_PACIENTE_ATENDIDO}" == "Robot automacoes site"        
            Clicar no elemento por texto    ${PACIENTE}[PARTICULAR]
        END
    END  

Inserir informações de pagamento
    [Arguments]    ${DADOS_PAGAMENTOS}

    IF    "${DADOS_PAGAMENTOS}" == "cartao valido" 
        Clique Genérico      ${CAMPO_NUMERO_CARTAO}
        Type Text            ${CAMPO_NUMERO_CARTAO}        ${DADOS_CARTAO}[NUMERO_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_VALIDADE_CARTAO}
        Type Text            ${CAMPO_VALIDADE_CARTAO}      ${DADOS_CARTAO}[VALIDADE_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_CVV_CARTAO}
        Type Text            ${CAMPO_CVV_CARTAO}        ${DADOS_CARTAO}[CVV_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_NOME_CARTAO}
        Type Text            ${CAMPO_NOME_CARTAO}       ${DADOS_CARTAO}[NOME_CARTAO]       delay=${DELAY}

        Clique Genérico    ${CAMPO_PARCELAS}
        Clique Genérico    ${OPCAO_PAGAMENTO_AVISTA}

    ELSE IF    "${DADOS_PAGAMENTOS}" == "checkup credito"  
    
        Clique Genérico      ${CAMPO_NUMERO_CARTAO_CHECKUP}
        Type Text            ${CAMPO_NUMERO_CARTAO_CHECKUP}        ${DADOS_CARTAO}[NUMERO_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_VALIDADE_CARTAO_CHECKUP}
        Type Text            ${CAMPO_VALIDADE_CARTAO_CHECKUP}      ${DADOS_CARTAO}[VALIDADE_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_CVV_CARTAO_CHECKUP}
        Type Text            ${CAMPO_CVV_CARTAO_CHECKUP}        ${DADOS_CARTAO}[CVV_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_NOME_CARTAO_CHECKUP}
        Type Text            ${CAMPO_NOME_CARTAO_CHECKUP}       ${DADOS_CARTAO}[NOME_CARTAO]       delay=${DELAY}

        Clique Genérico    ${CAMPO_PARCELAS}
        Clique Genérico    ${OPCAO_PAGAMENTO_AVISTA}
    
    ELSE IF    "${DADOS_PAGAMENTOS}" == "invalido"  
    
        Clique Genérico      ${CAMPO_NUMERO_CARTAO}
        Type Text            ${CAMPO_NUMERO_CARTAO}        ${DADOS_CARTAO}[NUMERO_INVALIDO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_VALIDADE_CARTAO}
        Type Text            ${CAMPO_VALIDADE_CARTAO}      ${DADOS_CARTAO}[VALIDADE_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_CVV_CARTAO}
        Type Text            ${CAMPO_CVV_CARTAO}        ${DADOS_CARTAO}[CVV_CARTAO]        delay=${DELAY}

        Clique Genérico      ${CAMPO_NOME_CARTAO}
        Type Text            ${CAMPO_NOME_CARTAO}       ${DADOS_CARTAO}[NOME_CARTAO]       delay=${DELAY}

        Clique Genérico    ${CAMPO_PARCELAS}
        Clique Genérico    ${OPCAO_PAGAMENTO_AVISTA}

    END
    
Realizar pagamento pelo metodo ${METODO_PAGAMENTO}

    IF    "${METODO_PAGAMENTO}" == "cartao valido"
        Validar texto na tela    Agora, online com cartão de crédito
        Clique Genérico    ${METODO_PAGAMENTO_CREDITO}
        Clicar no elemento por texto    Confirmar
        Inserir informações de pagamento    ${METODO_PAGAMENTO}
        Clicar no elemento por texto    Confirmar pagamento

    ELSE IF    "${METODO_PAGAMENTO}" == "na unidade"
        Validar texto na tela    Depois, na unidade
        Clique Genérico    ${METODO_PAGAMENTO_UNIDADE}
        Clicar no elemento por texto    Confirmar

    ELSE IF    "${METODO_PAGAMENTO}" == "cartao invalido"
        Validar texto na tela    Agora, online com cartão de crédito
        Clique Genérico    ${METODO_PAGAMENTO_CREDITO}
        Clicar no elemento por texto    Confirmar
        Inserir informações de pagamento    invalido
    
    ELSE IF    "${METODO_PAGAMENTO}" == "checkup credito"
        Validar texto na tela    Agora, online com cartão de crédito
        Clique Genérico    ${METODO_PAGAMENTO_CREDITO}
        Clicar no elemento por texto    Confirmar pagamento
        Inserir informações de pagamento    ${METODO_PAGAMENTO}
        Clicar no elemento por texto    Confirmar pagamento

    ELSE IF    "${METODO_PAGAMENTO}" == "convenio"
        Validar texto na tela    Agendamento coberto YALO
        Clique Genérico    ${METODO_PAGAMENTO_CONVENIO}
        Clicar no elemento por texto    Confirmar
    
    ELSE IF    "${METODO_PAGAMENTO}" == "pix"
        Validar texto na tela    Agora, com Pix
        Clique Genérico    ${METODO_PAGAMENTO_PIX}
        Clicar no elemento por texto    Confirmar

    END

Valido mensagem de ${TIPO_MENSAGEM}
    IF    "${TIPO_MENSAGEM}" == "consulta marcada"
        Wait For Elements State    xpath=//h1[contains(.,'${MENSAGENS}[CONSULTA_MARCADA]')]    visible
        Take Screenshot

    ELSE IF    "${TIPO_MENSAGEM}" == "consulta cancelada"        
        Wait For Elements State    xpath=//p[contains(.,'${MENSAGENS}[CONSULTA_CANCELADA]')]    visible
        Take Screenshot

    ELSE IF    "${TIPO_MENSAGEM}" == "consulta remarcada"        
        Wait For Elements State    xpath=//h1[contains(.,'${MENSAGENS}[CONSULTA_REAGENDADA]')]    visible
        Take Screenshot

    ELSE IF    "${TIPO_MENSAGEM}" == "exame marcado"        
        Wait For Elements State    xpath=//h1[contains(.,'${MENSAGENS}[EXAME_MARCADO]')]    visible
        Take Screenshot

    ELSE IF    "$${TIPO_MENSAGEM}" == "exame remarcado"        
        Wait For Elements State    xpath=//h1[contains(.,'${MENSAGENS}[EXAME_REAGENDADO]')]    visible
        Take Screenshot
    
    ELSE IF    "${TIPO_MENSAGEM}" == "compra concluída"
        Wait For Elements State    xpath=//h1[contains(.,'${MENSAGENS}[COMPRA_CONCLUIDA]')]    visible
        Take Screenshot

    ELSE IF    "${TIPO_MENSAGEM}" == "desconto"
        Wait For Elements State    ${MODAL_AVISO}  visible
        Validar texto na tela      ${MENSAGENS}[DESCONTO]  
        Take Screenshot
        Clicar no elemento por texto    Selecionar check-up com desconto    

    ELSE IF    "${TIPO_MENSAGEM}" == "limitação da compra"
        Wait For Elements State    ${MODAL_AVISO}  visible
        Validar texto na tela      ${MENSAGENS}[LIMITACAO_COMPRA]   
        Take Screenshot
        Clicar no elemento por texto    Voltar

    ELSE IF    "${TIPO_MENSAGEM}" == "erro"
        Wait For Elements State    ${MODAL_AVISO}  visible
        Validar texto na tela      ${MENSAGENS}[ERRO]   
        Clicar no elemento por texto    Voltar
    
    ELSE IF    "${TIPO_MENSAGEM}" == "cartao invalido"
        Validar texto na tela      ${MENSAGENS}[CARTAO_INVALIDO]   

    ELSE IF    "${TIPO_MENSAGEM}" == "nao agendavel com redirect para unidades"
        Validar texto na tela      ${MENSAGENS}[NAO_AGENDAVEL]
        Clicar no elemento por texto    Ver unidades e não pagar mais barato
        Validar texto na tela    Qual especialidade você procura?
    
    ELSE IF   "${TIPO_MENSAGEM}" == "QRCode gerado"
        Wait For Elements State    ${QRCODE}     visible
        Validar texto na tela      TestQRCodeEMVToken
        Validar texto na tela      Copiar código Pix

    END

Realizar fluxo de consulta ${CONSULTA_EXAME_TELEMED}
    IF    "${CONSULTA_EXAME_TELEMED}" == "clinico geral presencial"
        Clicar no agendamento               Consulta presencial
        Selecionar especialidade            clinica geral
        Clicar no elemento por texto        Continuar com o preço sem desconto
        Validar texto na tela               Selecione o dia e local
        Selecionar data com dia seguinte
        Clicar no elemento por texto        Ver mais unidades
        Selecionar unidade                  Santa Cruz        Sim
        Selecionar slot do medico           teste automatizdo
        Selecionar quem sera atendido: Robot automacoes site        Sim
        
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "clinico geral presencial yalo"
        Clicar no agendamento               Consulta presencial
        Selecionar especialidade            clinica geral 
        Clique Genérico                     ${BOTAO_PROXIMA_PAGINA}
        Validar texto na tela               Selecione o dia e local
        Selecionar data com dia seguinte
        Clicar no elemento por texto        Ver mais unidades
        Selecionar unidade                  Santa Cruz        Sim
        Selecionar slot do medico           teste automatizdo
        Selecionar quem sera atendido: Robot automacoes site yalo        Sim
        
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "clinico geral online"
        Clicar no agendamento            Consulta online
        Selecionar especialidade         clinica geral - online
        Clicar no elemento por texto     Continuar com o preço sem desconto
        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        amadeu sudario
        Selecionar quem sera atendido: Robot automacoes site        Sim
    
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "clinico geral online yalo"
        Clicar no agendamento            Consulta online
        Selecionar especialidade         clinica geral - online
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        amadeu sudario
        Selecionar quem sera atendido: Robot automacoes site yalo        Sim
                
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "odontologica"
        Clicar no agendamento            Odontologia
        Validar texto na tela            Agende pelo 4090-1510
        Clique Genérico                  ${BOTAO_AGENDAR_AGORA_ODONTO}
        Clique Genérico                  ${BOTAO_AGENDAR_ODONTO}
        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Selecionar unidade               Unidade Taboão        Sim
        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        erica cristina
        Selecionar quem sera atendido: Robot automacoes site        Sim
    
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "odontologica yalo"
        Clicar no agendamento            Odontologia
        Validar texto na tela            Agende pelo 4090-1510
        # Aguardar network ficar ocioso    7s
        Clique Genérico                  ${BOTAO_AGENDAR_AGORA_ODONTO}
        Clique Genérico                  ${BOTAO_AGENDAR_ODONTO}
        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Selecionar unidade               Unidade Taboão        Sim
        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        erica cristina
        Selecionar quem sera atendido: Robot automacoes site yalo        Sim
    
    ELSE IF    "${CONSULTA_EXAME_TELEMED}" == "odontologica yalo odonto"
        Clicar no agendamento            Odontologia
        Validar texto na tela            Agende pelo 4090-1510
        # Aguardar network ficar ocioso    7s
        Clique Genérico                  ${BOTAO_AGENDAR_AGORA_ODONTO}
        Clique Genérico                  ${BOTAO_AGENDAR_ODONTO}
        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Selecionar unidade               Unidade Taboão        Sim
        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        erica cristina
        Selecionar quem sera atendido: Robot automacoes site yalo odonto       Sim
    END
    
Realizar fluxo de exame ${EXAME_TIPO}

    IF    "${EXAME_TIPO}" == "centro medico"
        Clicar no agendamento            Exames
        Validar texto na tela            Onde você quer realizar seu exame?
        Clique Genérico                  ${CAMPO_SELECIONE_OPCAO}
        Clique Genérico                  ${OPCAO_SAO_PAULO_EXAMES}
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por placeholder    Digite o nome do exame        ULTRASSOM ABDOMEN TOTAL
        Clicar no elemento por texto     Continuar com o preço sem desconto
        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Aguardar network ficar ocioso    7s
        Selecionar unidade               Unidade Metrô Jabaquara
        Validar texto na tela            Escolha profissional e horário
        Aguardar network ficar ocioso    7s
        Clique Genérico                  ${HORARIO_AGENDAMENTO_EXAME}        
        Selecionar quem sera atendido: Robot automacoes site
    
    ELSE IF    "${EXAME_TIPO}" == "centro medico yalo"
        Clicar no agendamento            Exames
        Validar texto na tela            Onde você quer realizar seu exame?
        Clique Genérico                  ${CAMPO_SELECIONE_OPCAO}
        Clique Genérico                  ${OPCAO_SAO_PAULO_EXAMES}
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por placeholder    Digite o nome do exame        ULTRASSOM ABDOMEN TOTAL
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Aguardar network ficar ocioso    7s
        Selecionar unidade               Unidade Metrô Jabaquara
        Validar texto na tela            Escolha profissional e horário
        Aguardar network ficar ocioso    7s
        Clique Genérico                  ${HORARIO_AGENDAMENTO_EXAME}        
        Selecionar quem sera atendido: Robot automacoes site yalo
    
    ELSE IF    "${EXAME_TIPO}" == "nao agendavel"
        Clicar no agendamento            Exames
        Aguardar network ficar ocioso    7s
        Clique Genérico                  ${CAMPO_SELECIONE_OPCAO}
        Clique Genérico                  ${OPCAO_SAO_PAULO_EXAMES}
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por placeholder    Digite o nome do exame        HEMOGRAMA
    END

Realizar fluxo de cancelamento
    Clicar no elemento por texto        Ir para Área do Paciente 
    Clicar no elemento por xpath        ${MENU_HAMBURGUER}
    Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
    Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
    Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
    Validar texto na tela               Dados do agendamento
    Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
    Clicar no elemento por id           ${CAMPO_CANCELAMENTO}
    Validar texto na tela               Você deseja cancelar sua consulta?
    Clicar no elemento por id           ${CAMPO_MOTIVO_CANCELAMENTO}
    Clicar no elemento por data value    17
    Clicar no elemento por id           ${BOTAO_CONFIRMAR_CANCELAMENTO}

Realizar fluxo de reagendamento ${TIPO_REAGENDAMENTO}    
    IF   "${TIPO_REAGENDAMENTO}" == "clinico geral presencial"
        Clicar no elemento por texto        Ir para Área do Paciente 
        Clicar no elemento por xpath        ${MENU_HAMBURGUER}
        Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
        Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
        Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
        Validar texto na tela               Dados do agendamento
        Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
        Clicar no elemento por id           ${CAMPO_REAGENDAMENTO}
        
        Validar texto na tela               Selecione o dia e local
        Selecionar data com dia seguinte
        Clicar no elemento por texto        Ver mais unidades
        Selecionar unidade                  Santa Cruz            Sim
        Selecionar slot do medico           teste automatizdo     Nao            
        
    ELSE IF    "${TIPO_REAGENDAMENTO}" == "clinico geral presencial yalo"  
        Clicar no elemento por texto        Ir para Área do Paciente 
        Clicar no elemento por xpath        ${MENU_HAMBURGUER}
        Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
        Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
        Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
        Validar texto na tela               Dados do agendamento
        Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
        Clicar no elemento por id           ${CAMPO_REAGENDAMENTO}
    
        Validar texto na tela               Selecione o dia e local
        Selecionar data com dia seguinte
        Clicar no elemento por texto        Ver mais unidades
        Selecionar unidade                  Santa Cruz        Sim
        Selecionar slot do medico           teste automatizdo    Nao
        
    ELSE IF    "${TIPO_REAGENDAMENTO}" == "clinico geral online"
        Clicar no elemento por texto        Ir para Área do Paciente 
        Clicar no elemento por xpath        ${MENU_HAMBURGUER}
        Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
        Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
        Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
        Validar texto na tela               Dados do agendamento
        Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
        Clicar no elemento por id           ${CAMPO_REAGENDAMENTO}

        Validar texto na tela            Escolha profissional e horário
        Selecionar slot do medico        amadeu sudario    Nao
                
    ELSE IF    "${TIPO_REAGENDAMENTO}" == "odontologica"
        Clicar no elemento por texto        Ir para Área do Paciente 
        Clicar no elemento por xpath        ${MENU_HAMBURGUER}
        Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
        Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
        Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
        Validar texto na tela               Dados do agendamento
        Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
        Clicar no elemento por id           ${CAMPO_REAGENDAMENTO}

        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Selecionar unidade               Taboão            Sim
        Selecionar slot do medico        erica cristina    Nao

    ELSE IF    "${TIPO_REAGENDAMENTO}" == "exame centro medico"
        Clicar no elemento por texto        Ir para Área do Paciente 
        Clicar no elemento por xpath        ${MENU_HAMBURGUER}
        Clicar no elemento por id           ${HAMBURGUER_MEUS_AGENDAMENTOS}
        Clicar no elemento por id           ${BOTAO_MEUS_AGENDAMENTOS_PACIENTE}
        Clicar no elemento por id           ${BOTAO_SAIBA_MAIS_AGENDA}
        Validar texto na tela               Dados do agendamento
        Clicar no elemento por xpath        ${BOTAO_O_QUE_DESEJA}
        Clicar no elemento por id           ${CAMPO_REAGENDAMENTO}

        Validar texto na tela            Selecione o dia e local
        Selecionar data com dia seguinte
        Selecionar unidade               Unidade Metrô Jabaquara
        Validar texto na tela            Escolha profissional e horário
        Aguardar network ficar ocioso    7s
        Clique Genérico                  ${HORARIO_AGENDAMENTO_EXAME}  
        
    END

## CHECKUP

Selecionar pacote
    [Arguments]    ${PACOTE}

    Clique Genérico    ${CAMPO_PACOTE}
    Clicar no elemento por texto    ${PACOTE}

Iniciar fluxo de compra de check-up ${TIPO_CHECKUP}
    Clique Genérico    ${CAMPO_CHECKUP}

    IF    "${TIPO_CHECKUP}" == "particular"
        Selecionar pacote                ${PACOTE}[ROTINA_PARTICULAR]
        Clicar no elemento por texto     Continuar com o preço sem desconto
        Clicar no elemento por texto     ${PACIENTE}[PARTICULAR]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
    
    ELSE IF    "${TIPO_CHECKUP}" == "yalo"
        Selecionar pacote                ${PACOTE}[ROTINA_YALO]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por texto     ${PACIENTE}[YALO]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}

    ELSE IF    "${TIPO_CHECKUP}" == "particular sendo yalo"
        Selecionar pacote                ${PACOTE}[ROTINA_PARTICULAR]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por texto     ${PACIENTE}[YALO]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}

    ELSE IF    "${TIPO_CHECKUP}" == "yalo sendo particular"
        Selecionar pacote                ${PACOTE}[ROTINA_YALO]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
        Clicar no elemento por texto     ${PACIENTE}[PARTICULAR]
        Clique Genérico                  ${BOTAO_PROXIMA_PAGINA}
    END

Realizar fluxo de compra de check-up ${TIPO_CHECKUP}
    IF    "${TIPO_CHECKUP}" == "particular"
        Iniciar fluxo de compra de check-up particular
        Realizar pagamento pelo metodo checkup credito
    
    ELSE IF    "${TIPO_CHECKUP}" == "yalo"
        Iniciar fluxo de compra de check-up yalo
        Realizar pagamento pelo metodo checkup credito
    END

Valido redirecionamento para ${ETAPA_FUNIL}
    IF    "${ETAPA_FUNIL}" == "seleção de novo pacote"
        Wait For Elements State    xpath=//h2[@class='estilosComum_title__rG_AF']  visible
        Validar texto na tela      Qual check-up você precisa?
        Take Screenshot
    END

Valido a permanência na ${ETAPA_FUNIL}
    IF    "${ETAPA_FUNIL}" == "seleção de paciente"
        Wait For Elements State    xpath=//h1[@class='estilosComum_title__9P_Z3']  visible
        Validar texto na tela      Para quem vai ser o check-up?
        Take Screenshot
    END

