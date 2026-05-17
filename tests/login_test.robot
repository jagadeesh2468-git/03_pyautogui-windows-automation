*** Settings ***
Resource          ../resources/common.resource
Test Setup        Launch Application
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure
Suite Teardown    Close Application


*** Variables ***
${VALID_USER}         testuser@company.com
${VALID_PASS}         ValidPass@123
${INVALID_USER}       unknown@company.com
${INVALID_PASS}       WrongPass999


*** Test Cases ***
TC_001 Successful Login With Valid Credentials
    [Documentation]    Verify that a valid user can log in and reach the dashboard.
    [Tags]    smoke    login    P1
    Wait For Login Screen
    Enter Username    ${VALID_USER}
    Enter Password    ${VALID_PASS}
    Click Login Button
    Dashboard Should Be Displayed

TC_002 Login Fails With Invalid Password
    [Documentation]    Verify error message is shown when password is incorrect.
    [Tags]    regression    login    P2
    Wait For Login Screen
    Enter Username    ${VALID_USER}
    Enter Password    ${INVALID_PASS}
    Click Login Button
    Login Error Should Be Displayed

TC_003 Login Fails With Unregistered User
    [Documentation]    Verify error message is shown for an unregistered email.
    [Tags]    regression    login    P2
    Wait For Login Screen
    Enter Username    ${INVALID_USER}
    Enter Password    ${INVALID_PASS}
    Click Login Button
    Login Error Should Be Displayed

TC_004 Username Field Accepts Maximum Characters
    [Documentation]    Verify the username field handles long input without crashing.
    [Tags]    boundary    login    P3
    Wait For Login Screen
    ${long_email}=    Set Variable    ${'a' * 64}@${'b' * 63}.com
    Enter Username    ${long_email}
    Enter Password    ${VALID_PASS}
    Click Login Button
    Login Error Should Be Displayed


*** Keywords ***
Launch Application
    Log    Starting application: ${APP_EXE}
    Run Process    ${APP_EXE}    shell=True    alias=app
    Dynamic Wait For Element    ${TEMPLATES_DIR}/login_screen.png    timeout=${STARTUP_TIMEOUT}

Close Application
    Click If Visible    ${TEMPLATES_DIR}/close_button.png

Wait For Login Screen
    Dynamic Wait For Element    ${TEMPLATES_DIR}/login_screen.png    timeout=${STARTUP_TIMEOUT}

Enter Username
    [Arguments]    ${username}
    Resolution Aware Click    ${TEMPLATES_DIR}/username_field.png    confidence=${CONFIDENCE_HIGH}
    Safe Type    ${username}

Enter Password
    [Arguments]    ${password}
    Resolution Aware Click    ${TEMPLATES_DIR}/password_field.png    confidence=${CONFIDENCE_HIGH}
    Safe Type    ${password}

Click Login Button
    Resolution Aware Click    ${TEMPLATES_DIR}/login_button.png    confidence=${CONFIDENCE_MEDIUM}

Dashboard Should Be Displayed
    Dynamic Wait For Element    ${TEMPLATES_DIR}/dashboard_header.png    timeout=${DEFAULT_TIMEOUT}

Login Error Should Be Displayed
    Dynamic Wait For Element    ${TEMPLATES_DIR}/login_error_banner.png    timeout=${SHORT_WAIT}
