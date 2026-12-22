*** Settings ***
Library       SeleniumLibrary
Suite Teardown    Close All Browsers

*** Variables ***
${baseurl}        https://the-internet.herokuapp.com/
${checkboxlocator}        //a[text()="Checkboxes"]

${checkbox1}           //form[@id="checkboxes"]/input[2]

*** Test Cases ***
to test elemnet is viisble
    Open browser     ${baseurl}
    Page Should Contain Element      ${checkboxlocator}
    Click Element         ${checkboxlocator}
    Checkbox Should Be Selected      ${checkbox1}