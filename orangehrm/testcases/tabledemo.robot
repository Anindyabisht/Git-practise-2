*** Settings ***

Library      SeleniumLibrary
Library    Collections

*** Variables ***
${site_url}      https://${site_uri}
${site_uri}      testautomationpractice.blogspot.com/
${expected_page_title}     Automation Testing Practice
${username}             //input[@id="name"]
${email}               //input[@id="email"]
${phone}               //input[@id="phone"]
${address}             //textarea[@id="textarea"]
${gender_btn}          //input[@id="male" and @type="radio"]
#${gender_btn_2}        //input[@id="female" and @type="radio"]
${gender_btn_2}        //input[@id="female" and @type="radio"]
${days_checkbox}       //input[@id="monday" and @type="checkbox"]
${browser}            FireFox
${input_username}       Anindya
${input_email}            xyz.gmail.com
${input_phone}            676y9p281296146
${input_address}           bjbd dg;jnjgn;lnb onigieorngioer n;blkdndlkng
${submit_btn}            //button[@class="submit-btn"]

*** Test Cases ***
To test form filling 
    open browser     ${site_url}    ${browser}
    maximize browser window
    ${Actual_page_title}=      Get Title
    Should Be Equal As Strings    ${Actual_page_title}    ${expected_page_title}
    input text     ${username}     ${input_username}
    input text     ${email}        ${input_email}
    input text     ${phone}        ${input_phone}
    input text     ${address}      ${input_address}
    Select Radio Button      gender    male
    Page should contain checkbox      ${days_checkbox}
    Select From List By Value    id="country"    United Kingdom
    Select From List By Value    id="animals"     3
    Input Text    id="start-date"    2025-08-10
    Input Text    id="end-date"    2025-09-10
    Click button     ${submit_btn}
    