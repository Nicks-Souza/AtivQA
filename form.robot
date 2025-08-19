*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}                 https://demoqa.com/automation-practice-form?noads=true
${BROWSER}             chrome
${input_fname}         id:firstName
${input_sname}         id:lastName
${input_email}         id:userEmail
${input_phone}         id:userNumber
${input_birth}         id:dateOfBirthInput
${textarea_address}    id:currentAddress
${button_submit}       id:submit

*** Keywords ***
Abrir navegador e acessar site
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Preencher campos
    Input Text    ${input_fname}    Nicolas
    Input Text    ${input_sname}    Souza
    Input Text    ${input_email}    nicolas@email.com
    Input Text    ${input_phone}    21999999999
    
    # Scrolla até o final da página para evitar o anúncio
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    # Selecionar gênero (radio button)
    Click Element    xpath=//label[text()='Male']

    # Selecionar data de nascimento (abrindo calendário)
    Click Element    ${input_birth}
    # Exemplo: selecionar mês e ano e clicar no dia
    Select From List By Label    class=react-datepicker__month-select    June
    Select From List By Label    class=react-datepicker__year-select     2006
    Click Element    xpath=//div[@class='react-datepicker__day react-datepicker__day--016']

    # Selecionar Subjects (campo de autocomplete)
    Input Text    id:subjectsInput    Biology
    Press Keys    id:subjectsInput    ENTER

    # Selecionar hobbies (checkbox)
    Click Element    xpath=//label[text()='Sports']
    Click Element    xpath=//label[text()='Reading']

    # Preencher endereço
    Input Text    ${textarea_address}    Rua Exemplo, 123 - Petrópolis
    
    # Selecionar Estado e Cidade
    Click Element    id:state
    Click Element    xpath=//div[text()='NCR']

    Click Element    id:city
    Click Element    xpath=//div[text()='Delhi']

Clicar em submit
    Scroll Element Into View    ${button_submit}
    Click Button    ${button_submit}

Fechar navegador
    Close Browser

*** Test Cases ***
Cenario 1: Preencher formulario
    Abrir navegador e acessar site
    Preencher campos
    Clicar em submit
    Fechar navegador
