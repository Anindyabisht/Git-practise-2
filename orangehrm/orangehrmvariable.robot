*** Variables ***

${URL}    https://opensource-demo.orangehrmlive.com/
${LOGINID}    Admin
${PASSWORD}    admin123
${browser}     Firefox
${USER_ADMIN_Text}     //p[text()='Username : Admin']
${PASSWORD_admin}      //p[text()='Password : admin123']
${login_icon}           //i[@class='oxd-icon bi-person oxd-input-group__label-icon']
${login_text}           //label[@class='oxd-label' and text()='Username']
${login_inputbox}       //input[@name='username']
${password_icon}        //i[@class='oxd-icon bi-key oxd-input-group__label-icon']
${password_text}        //label[@class='oxd-label' and text()='Password']
${password_inputbox}     //input[@name='password']
${submit_button}         //button[@class='oxd-button oxd-button--medium oxd-button--main orangehrm-login-button']
${dropdown}               //i[@class="oxd-icon bi-caret-down-fill oxd-userdropdown-icon"]
${logout}                 (//a[@class='oxd-userdropdown-link'])[4]
${gender}                  (//span[@class='oxd-radio-input oxd-radio-input--active --label-right oxd-radio-input'])[2]
${input}                   (//a[@class='oxd-main-menu-item'])[6]



*** Comments ***
locator for icon 
loactor for employee input1  //input[@class="oxd-input oxd-input--active orangehrm-firstname"]
locator for employee input2
locator for employee input3
loactor for employee id
.locator for other id
locator for driver license
locator for nationality
locator for dob
locator for maritary license
loactor for expiry linsense 