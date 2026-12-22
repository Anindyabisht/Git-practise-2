*** Settings ***
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${URL}              https://www.saucedemo.com/
${USERNAME}     //input[@name="user-name"]
${PASSWORD}     //input[@name="password"]
${LOGINBUTTON}    //input[@name="login-button"]
${LOGINID}          standard_user
${PASSWORDINPUT}         secret_sauce
${DASHBOARD}     carry.allTheThings() with the sleek, streamlined Sly Pack that melds uncompromising style with unequaled laptop and tablet protection.
${PRODUCT}      //div[text()="${DASHBOARD}"]

*** Test Cases ***
Verify Successful Login To Swag Labs
    [Documentation]    Tests successful login to Swag Labs using standard_user credentials
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME}
    FOR  ${user}   IN   range  1   3 
        Input Text    ${USERNAME}    ${LOGINID}
        Input Text    ${PASSWORD}    ${PASSWORDINPUT}
        Click Element    ${LOGINBUTTON}
        Wait Until Element Is Visible    ${PRODUCT}     10s
        Element Should Be Visible    ${PRODUCT}
        #[Teardown]    Close Browser
        Go To      ${URL}
    END