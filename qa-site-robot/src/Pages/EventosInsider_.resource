*** Settings ***
Documentation                Keywords referentes aos cenários de Eventos Insider    
Resource    ../utils/packpage.robot    

*** Variables ***
${BROWSER}    chromium 
${URL}    https://revampsitedev.drconsulta.com
${URL_HOM}    https://revampsitehomolog.drconsulta.com
${TIMEOUT}    10s
${USUARIO_EMAIL}    usuarioautomacaosite@drconsulta.com
${USUARIO_CPF}    39507870890
${USUARIO_SENHA}    teste123
#${EXAME}    18-HIDROXICORTICOSTERONA  
${EXAME}    Coagulograma Completo   
${LOCALIZACAO}    São Paulo - SP    
${ESPECIALIDADE}    CLINICA GERAL    
${UNIDADE}    jabaquara    
${CEP}    08152
${CHECKUP}    CHECK-UP DO CORAÇÃO CARTÃO DRC
${NUMERO_CARTAO}    4111111111111111
${VALIDADE_CARTAO}    03/30    
${CVC_CARTAO}    737
${NOME_CARTAO}    Teste Cartao Site
${FORMA_PGTO}    "1x de R$255,00"

## TIPOS DE TAGS
${TIPO_TAG_USER}    user
${TIPO_TAG_PAGE}    page
${TIPO_TAG_BASKET}    basket
${TIPO_TAG_LISTING}    listing
${TIPO_TAG_PRODUCT}    product
${TIPO_TAG_TRANSACTION}    transaction

## URLS DAS PAGINAS
${URL_PAGINA_HOME}    ${URL}
${URL_PAGINA_EXAMES}    ${URL}/servicos/exames 
${URL_PAGINA_CONSULTAS}    ${URL}/servicos/consultas 
${URL_PAGINA_CIRURGIAS}    ${URL}/servicos/cirurgias
${URL_PAGINA_CHECKUPS}    ${URL}/servicos/checkups
${URL_PAGINA_CENTROS_MEDICOS}    ${URL}/centrosmedicos
${URL_PAGINA_TOMOGRAFIA}    ${URL}/servicos/exames/tomografia/buscas
${URL_PAGINA_ODONTOLOGIA}    ${URL}/servicos/consultas/odontologia 
${URL_PAGINA_CARTAO_DRCONSULTA}    ${URL}/parceiros/cartao-drconsulta
${URL_PAGINA_DADOS_USUARIO}    ${URL}/user/portal


*** Keywords ***
    # Helpers específicos podem ser adicionados aqui
Dado que o usuário acessa a página inicial
    Abrir o navegador     
    Realizar o Login
    #Sleep    ${TIMEOUT}

Abrir o navegador     
    New Browser    browser=${BROWSER}   headless=False    channel=chrome

Realizar o Login
    [Arguments]    ${cpf}=${USUARIO_CPF}    ${senha}=${USUARIO_SENHA}
    New Page    ${URL}/login
    Set Browser Timeout    ${TIMEOUT}
    Wait For Elements State    id=loginInput    visible    timeout=${TIMEOUT}
    Wait For Elements State    id=senhaInput    visible    timeout=${TIMEOUT}
    Fill Text    id=loginInput    ${cpf} 
    Fill Text    id=senhaInput    ${senha}
    Click    id=loginBtn


Quando a tag ${TIPO_TAG} é disparada na página ${URL_PAGINA}
    [Arguments]    ${tag}=${EMPTY}      
    
    IF    "${TIPO_TAG}" == "user" and "${URL_PAGINA}" == "home"               
        ${tag}=    Set Variable    ${TIPO_TAG_USER}        
    END  

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "home"                      
        Go To    ${URL_PAGINA_HOME}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}             
    END 

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "exames"      
        Go To    ${URL_PAGINA_EXAMES}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END 
    
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "consultas"      
        Go To    ${URL_PAGINA_CONSULTAS}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END 
    
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "cirurgias"      
        Go To    ${URL_PAGINA_CIRURGIAS}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "centros_medicos"      
        Go To    ${URL_PAGINA_CENTROS_MEDICOS}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END    

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "tomografia"      
        Go To    ${URL_PAGINA_TOMOGRAFIA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "odontologia"      
        Go To    ${URL_PAGINA_ODONTOLOGIA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   

    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "cartao-drconsulta"      
        Go To    ${URL_PAGINA_CARTAO_DRCONSULTA}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END       
    IF    "${TIPO_TAG}" == "page" and "${URL_PAGINA}" == "usuario"      
        Go To    ${URL_PAGINA_DADOS_USUARIO}
        ${tag}=    Set Variable    ${TIPO_TAG_PAGE}        
    END   
    IF    "${TIPO_TAG}" == "basket" and "${URL_PAGINA}" == "carrinho"          
        ${tag}=    Set Variable    ${TIPO_TAG_BASKET}        
    END 
    
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "exames"      
        Go To    ${URL_PAGINA_EXAMES}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END 
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "consultas"      
        Go To    ${URL_PAGINA_CONSULTAS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END    
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "cirurgias"      
        Go To    ${URL_PAGINA_CIRURGIAS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END 
    IF    "${TIPO_TAG}" == "listing" and "${URL_PAGINA}" == "centrosmedicos"      
        Go To    ${URL_PAGINA_CENTROS_MEDICOS}
        ${tag}=    Set Variable    ${TIPO_TAG_LISTING}        
    END   

    Capturar a tag ${tag} do insider object       
  

Capturar a tag ${TIPO_TAG} do insider object 
    Wait For Function
    ...    pageFunction=() => window.insider_object && window.insider_object.${TIPO_TAG}
    ...    timeout=10s
    ${json_string}=    Evaluate JavaScript
    ...    ${None}
    ...    () => JSON.stringify(window.insider_object)  
         
    ${insider_dicionario}=    Evaluate    json.loads($json_string)    modules=json
    Log To Console    ${insider_dicionario}  
    Set Test Variable    ${insider_dicionario}    

Então a tag user deve conter as informações de identificação do usuário 
    Validar se a tag user foi disparada corretamente
    Validar se o campo email esta com valor true ou false
    Validar se campo birthday esta no formato AAAA-MM-DD
    Validar se o campo language está com valor pt_BR
    Validar se nenhum campo vazio esta sendo enviado   

Então a tag page deve ser enviada como tipo Home Page  
    Validar se a tag page home foi disparada corretamente     

Quando o usuário acessa as páginas de categoria:
    [Arguments]    @{paginas}
    FOR    ${pagina}    IN    @{paginas}
        Log To Console    Verificando página: ${pagina}
        Quando a tag page é disparada na página ${pagina}
        Então a tag page tipo Category é enviada em todas as páginas de categoria 
    END

Então a tag page tipo Category é enviada em todas as páginas de categoria 
    Should Not Be Empty    ${insider_dicionario}    
    Should Contain    ${insider_dicionario}    page    
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Category  

Quando realizo o agendamento de um exame 
    Go To    ${URL_PAGINA_EXAMES}
    Wait For Elements State     //input[@placeholder="Busca por exames"]   visible 
    Fill Text    //input[@placeholder="Busca por exames"]    tomografia cranio     
    Wait For Elements State    //button[contains(., "Buscar")]   visible
    Click    //button[contains(., "Buscar")]   
    Sleep    2s
    Wait For Elements State    //button[contains(., "Agendar")] >> nth=0    visible
    Click    //button[contains(., "Agendar")] >> nth=0      
   

Então a tag page é enviada como tipo Product 
    Capturar a tag ${TIPO_TAG_PAGE} do insider object   
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    page    
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Product      

Quando acessar a página de carrinho de compras    
    [Arguments]    ${exame}=${EXAME}    ${localizacao}=${LOCALIZACAO}    ${especialidade}=${ESPECIALIDADE}    ${unidade}=${UNIDADE}    ${cep}=${CEP}
    Log To Console    Buscar exame: ${exame}, Localização: ${localizacao}, Especialidade: ${especialidade}, Unidade: ${unidade}, CEP: ${cep}
    Buscar Exame
    Informar localidade
    Agendar Consulta
    Inserir informações de pagamento    

Então a tag page tipo Basket é enviada na página de carrinho      
    Capturar a tag ${TIPO_TAG_PAGE} do insider object    
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page   
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Basket 

Então a tag page deve ser enviada como tipo Other 
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page  
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Other  

Então a tag page deve ser enviada como tipo Confirmation 
    Capturar a tag ${TIPO_TAG_PAGE} do insider object   
    Should Not Be Empty    ${insider_dicionario}    
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    page  
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Confirmation    

Então a tag basket deve ser enviada com as informações dos produtos  
    Capturar a tag ${TIPO_TAG_BASKET} do insider object                
    Should Not Be Empty    ${insider_dicionario}        
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    basket    

    ${basket}=    Get From Dictionary    ${insider_dicionario}    basket  

    Dictionary Should Contain Key    ${basket}    total  
    Dictionary Should Contain Key    ${basket}    currency
    Dictionary Should Contain Key    ${basket}    line_items     
    Should Be True    ${basket["total"]} > 0    
    Should Be Equal As Strings    ${basket["currency"]}    BRL

    ${line_items}=    Get From Dictionary    ${basket}    line_items     
    Should Not Be Empty    ${line_items}

    FOR    ${item}    IN    @{line_items}   
        Dictionary Should Contain Key    ${item}    product
        Dictionary Should Contain Key    ${item}    quantity 
        Dictionary Should Contain Key    ${item}    subtotal    

        ${produto}=    Get From Dictionary    ${item}    product     
      
        Dictionary Should Contain Key    ${produto}    id
        Dictionary Should Contain Key    ${produto}    name
        Dictionary Should Contain Key    ${produto}    unit_price
        Dictionary Should Contain Key    ${produto}    unit_sale_price
        Dictionary Should Contain Key    ${produto}    url
        Dictionary Should Contain Key    ${produto}    product_image_url
      
        Should Not Be Empty    ${produto["id"]}
        Should Not Be Empty    ${produto["name"]}       
        Should Not Be Empty    ${produto["url"]}
        Should Not Be Empty    ${produto["product_image_url"]}

        Should Be True    ${produto["unit_price"]} > 0
        Should Be True    ${produto["unit_sale_price"]} > 0
        Should Be Equal As Strings    ${produto["currency"]}    BRL
    END     

Então a tag listing deve ser enviada com campos obrigatórios preenchidos
  
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    listing
  
    Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[listing]
    ${listing}=    Get From Dictionary    ${insider_dicionario}    listing
    ${items}=      Get From Dictionary    ${listing}           items    
    Run Keyword And Continue On Failure    Should Not Be Empty    ${items}   

    FOR    ${item}    IN    @{items}         
        ${product_image_url}=    Get From Dictionary    ${item}    product_image_url
        Run Keyword And Continue On Failure    Should Not Be Empty    ${product_image_url}         
        ${url}=    Get From Dictionary    ${item}    url
        Run Keyword And Continue On Failure    Should Not Be Empty    ${url}    
    END
Então a tag product deve ser enviada com as informações dos produtos  
    Capturar a tag ${TIPO_TAG_PRODUCT} do insider object   
    Should Not Be Empty    ${insider_dicionario}   
    Should Contain    ${insider_dicionario}    product
  
    Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[product]
    ${produto}=    Get From Dictionary    ${insider_dicionario}    product   
     
    Dictionary Should Contain Key    ${produto}    id
    Dictionary Should Contain Key    ${produto}    name
    Dictionary Should Contain Key    ${produto}    taxonomy
    Dictionary Should Contain Key    ${produto}    currency
    Dictionary Should Contain Key    ${produto}    unit_price
    Dictionary Should Contain Key    ${produto}    unit_sale_price
    Dictionary Should Contain Key    ${produto}    url
    Dictionary Should Contain Key    ${produto}    product_image_url
      
    Should Not Be Empty    ${produto["id"]}
    Should Not Be Empty    ${produto["name"]}   
    Should Not Be Empty    ${produto["taxonomy"]}    
    Should Not Be Empty    ${produto["url"]}
    Should Not Be Empty    ${produto["product_image_url"]}

    Should Be True    ${produto["unit_price"]} > 0
    Should Be True    ${produto["unit_sale_price"]} > 0
    Should Be Equal As Strings    ${produto["currency"]}    BRL
   

## TAG USER
Validar se a tag user foi disparada corretamente
    Should Not Be Empty    ${insider_dicionario}  
    Should Contain    ${insider_dicionario}    user  
Validar se o campo email esta com valor true ou false
    ${email_optin}=    Set Variable    ${insider_dicionario["user"]["email_optin"]}
    Should Be True    ${email_optin} == True or ${email_optin} == False
Validar se campo birthday esta no formato AAAA-MM-DD   
    Run Keyword And Continue On Failure     Should Match Regexp    ${insider_dicionario}[user][birthday]   ^\\d{4}-\\d{2}-\\d{2}$    msg=Birthday não está no formato AAAA-MM-DD 
Validar se o campo language está com valor pt_BR
    Run Keyword And Continue On Failure     Should Be Equal As Strings    ${insider_dicionario}[user][language]  pt_BR 
Validar se nenhum campo vazio esta sendo enviado
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][name] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][surname] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][email] 
     Run Keyword And Continue On Failure    Should Not Be Empty    ${insider_dicionario}[user][birthday] 

## TAG PAGE
Validar se a tag page home foi disparada corretamente
    Should Not Be Empty    ${insider_dicionario}    
    Should Contain    ${insider_dicionario}    page       
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${insider_dicionario}[page][type]  Home 


## TAG BASKET
Buscar Exame
    Wait For Elements State    id=cta-exames    visible       
    Click    id=cta-exames  

    Wait For Elements State    //input[@data-testid="radioInput"] >> nth=0    visible    
    Click    //input[@data-testid="radioInput"] >> nth=0 

    Wait For Elements State    //button[contains(., "Confirmar paciente")]   visible
    Click    //button[contains(., "Confirmar paciente")]

    Wait For Elements State    //input[@name="searchInput"]    visible   
    Fill Text    //input[@name="searchInput"]    ${exame}    
   
    Wait For Elements State    xpath=//button[contains(., "Adicionar")] >> nth=1  visible
    Click    xpath=//button[contains(., "Adicionar")] >> nth=1 

    Wait For Elements State    //button[contains(., "Confirmar seleção de exames")]   visible
    Click    //button[contains(., "Confirmar seleção de exames")]

    Wait For Elements State    //button[contains(., "Confirmar exames")]   visible
    Click    //button[contains(., "Confirmar exames")]
  

Informar localidade
    Wait For Elements State    //input[@name="searchInput"]    visible   
    Fill Text    //input[@name="searchInput"]    08152

    Wait For Elements State    //h3[contains(., '08152')]    visible
    Click    //h3[contains(., '08152')]   
    Sleep    3s

    Wait For Elements State    //button[contains(., "Confirmar endereço")]   visible
    Click    //button[contains(., "Confirmar endereço")] 

    Wait For Elements State    //input[@data-testid="checkboxInput"]    visible
    Click    //input[@data-testid="checkboxInput"]   

    Wait For Elements State    //button[contains(., "Estou ciente das instruções de preparo")]   visible
    Click    //button[contains(., "Estou ciente das instruções de preparo")] 

    Wait For Elements State    //span[@data-testid="acordeaoHeaderTexto"]    visible
    Click    //span[@data-testid="acordeaoHeaderTexto"]   

 
    Wait For Elements State    xpath=//div[@data-testid='containerInput']    visible
    Wait For Elements State    xpath=//div[@data-testid='containerInput']    enabled
    Click                      xpath=//div[@data-testid='containerInput']
    Sleep    2s
    Wait For Elements State    xpath=//div[contains(@class,'_opcaoDropdownUnicaEscolha')]//span[normalize-space()='Jabaquara']    visible
    Click                      xpath=//div[contains(@class,'_opcaoDropdownUnicaEscolha')]//span[normalize-space()='Jabaquara']        
    Wait For Elements State    //button[contains(., "Confirmar seleção")]   visible
    Click    //button[contains(., "Confirmar seleção")]  

    Log To Console    Seguir para confirmação   

    Wait For Elements State    //button[contains(., "Seguir para confirmação")]   visible
    Click    //button[contains(., "Seguir para confirmação")]  

Agendar Consulta
   Log To Console    Confirmar agendamento
   Wait For Elements State    //button[contains(., "Seguir para pagamento")]   visible
   Click    //button[contains(., "Seguir para pagamento")] 
  # Wait For Elements State    //button[contains(., "Confirmar agendamento")]   visible
   #Click    //button[contains(., "Confirmar agendamento")]   
   
Inserir informações de pagamento 
    Log To Console    Informaçoes de Pagamento    

    #Wait For Elements State   //label[@data-testid='labelInput'] >> nth=0   visible
    #Fill Text    //label[@data-testid='labelInput'] >> nth=0   737  

    #Wait For Elements State   xpath=//label[text()='Parcelas']   visible
    #Click    xpath=//label[text()='Parcelas'] 

    #Wait For Elements State   xpath=//span[text()='1x sem juros de R$ 26,00']   visible
    #Click    xpath=//span[text()='1x sem juros de R$ 26,00'] 

    #Wait For Elements State    //button[contains(., "Confirmar pagamento")]   visible
    #Click    //button[contains(., "Confirmar pagamento")]   

Quando realizar fluxo de agendamento de check-up 
    [Arguments]    ${checkup}=${CHECKUP}    ${numero_cartao}=${NUMERO_CARTAO}    ${validade_cartao}=${VALIDADE_CARTAO}    ${cvc_cartao}=${CVC_CARTAO}    ${nome_cartao}=${NOME_CARTAO}    ${forma_pgto}=${FORMA_PGTO} 
    Buscar Exame de Checkup   
    Confirmar Pagamento com Cartão   

Buscar Exame de Checkup  
    Wait For Elements State    id=cta-checkups   visible
    Click    id=cta-checkups
    Sleep    5s

    Wait For Elements State    id=checkup-autocomplete   visible
    Click    id=checkup-autocomplete
    Click    xpath=//li[contains(.,"${checkup}")] 
    Wait For Elements State    id=modal-next    visible    timeout=${TIMEOUT}   
    Click    id=modal-next

    Wait For Elements State    id=patient-radio-for-who-radio-for-me   visible
    Click    id=patient-radio-for-who-radio-for-me
    Wait For Elements State    id=modal-next    visible    timeout=${TIMEOUT}   
    Click    id=modal-next

Confirmar Pagamento com Cartão  
    Wait For Elements State    id=component-radio-1   visible
    Click    id=component-radio-1
    Wait For Elements State    //button[contains(., "Confirmar pagamento")]   visible
    Click    //button[contains(., "Confirmar pagamento")]

    Wait For Elements State    id=numero-cartao   visible
    Fill Text    id=numero-cartao    ${numero_cartao}
    Wait For Elements State    id=validade-cartao   visible
    Fill Text    id=validade-cartao    ${validade_cartao}
    Wait For Elements State    id=card-security-code   visible
    Fill Text    id=card-security-code    ${cvc_cartao}
    Wait For Elements State    id=nome-cartao   visible
    Fill Text    id=nome-cartao    ${nome_cartao}
    Click    xpath=//div[@role="combobox"]
    Click    xpath=//li[contains(., ${forma_pgto})]

    Wait For Elements State    //button[contains(., "Confirmar pagamento")]   visible
    Click    //button[contains(., "Confirmar pagamento")]
    Sleep    5s

 Então a tag transaction deve ser enviada com as informações da transação realizada
    Capturar a tag ${TIPO_TAG_TRANSACTION} do insider object   
    Should Not Be Empty    ${insider_dicionario}        
    Run Keyword And Continue On Failure    Should Contain    ${insider_dicionario}    transaction    

    ${transaction}=    Get From Dictionary    ${insider_dicionario}    transaction  

    Dictionary Should Contain Key    ${transaction}    total  
    Dictionary Should Contain Key    ${transaction}    currency
    Dictionary Should Contain Key    ${transaction}    line_items  
           
    Should Be True    ${transaction["total"]} > 0   

    Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${transaction}    bank_name  
    Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${transaction}    payment_type    

    ${line_items}=    Get From Dictionary    ${transaction}    line_items     
    Should Not Be Empty    ${line_items}

    FOR    ${item}    IN    @{line_items}   
        Dictionary Should Contain Key    ${item}    product
        Dictionary Should Contain Key    ${item}    quantity 
        Dictionary Should Contain Key    ${item}    subtotal 
        Should Be True    ${item["subtotal"]} > 0       

        ${produto}=    Get From Dictionary    ${item}    product     
      
        Dictionary Should Contain Key    ${produto}    id
        Dictionary Should Contain Key    ${produto}    name
        Dictionary Should Contain Key    ${produto}    taxonomy
        Dictionary Should Contain Key    ${produto}    unit_price
        Dictionary Should Contain Key    ${produto}    unit_sale_price          
      
        Should Not Be Empty    ${produto["id"]}
        Should Not Be Empty    ${produto["name"]}       
        Run Keyword And Continue On Failure  Should Not Be Empty    ${produto["taxonomy"]}     

        Should Be True    ${produto["unit_price"]} > 0
        Should Be True    ${produto["unit_sale_price"]} > 0

        Run Keyword And Continue On Failure     Dictionary Should Not Contain Key    ${produto}    stock           
    END  

 
        




    
