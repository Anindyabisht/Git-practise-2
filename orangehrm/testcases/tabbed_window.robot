*** Settings ***
Library      SeleniumLibrary
Library      Collections
Library      OperatingSystem

*** Variables ***


${page_heading}   //img[@alt="image not displaying"]
${Expected_page_title}     File input - Multi select
${home_page}   //a[contains(text(),"Home")]
${browser_btn}      css:[name="input4[]"]
${site_url}       https://demo.automationtesting.in/FileUpload.html
${browser}       FireFox
${img_path}      C:/Users/admin/OneDrive/Desktop/khatli.jpg
${upload_btn}      css:.btn.btn-default.fileinput-upload.fileinput-upload-button
*** Test Cases ***

[Documentation]to test tabbed windows.
    open browser    ${site_url}   ${browser}
    Maximize browser window
    
    ${Actual_page_title}=       Get title
    Should Be Equal As Strings    ${Actual_page_title}   ${Expected_page_title}
    #Click Button     ${browser_btn}
    File Should Exist    ${img_path}
    Choose File         ${browser_btn}         ${img_path}
    Click Button      ${upload_btn}
    Close browser