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

[Documentation]to browser related keywords
...   
    open browser    ${site_url}   ${browser}
    ${loc}=       get location
    log to console        ${loc}


    go to     https://automationtesting.in/
    ${loc}=       get location
    log to console        ${loc}


    go back      
    ${loc}=       get location
    log to console        ${loc}
    