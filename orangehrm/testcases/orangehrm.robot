*** Settings ***
Library    RequestsLibrary
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${username}         //input[ @name="username" ]
${password}         //input[ @name="password" ]
${submit_button}         //button[@class='oxd-button oxd-button--medium oxd-button--main orangehrm-login-button']
${URL}                   https://opensource-demo.orangehrmlive.com/
${PASSWORD}    admin123
${LOGINID}    Admin
${dashboard}             //h6[text()='Dashboard']

*** Test Cases ***
to tets looping
    Open browser     ${URL}
    Maximize Browser Window 
    Wait Until Element Is Visible    ${username}    
    Input Text      ${username}    ${LOGINID}
    Input Text      ${password}    ${PASSWORD}
    Click button       ${submit_button}
    Sleep         5s
    #Wait Until Element Is Visible    ${dashboard}    15s
       
    Page Should Contain Element     ${dashboard}
