*** Settings ***
Library    ../keywords/pyautogui_keywords.py    confidence_default=0.85    timeout_default=15
Library    OperatingSystem
Library    String
Library    Collections


*** Variables ***
# Confidence thresholds
${CONFIDENCE_HIGH}        0.92
${CONFIDENCE_MEDIUM}      0.85
${CONFIDENCE_LOW}         0.75

# Timing
${DEFAULT_TIMEOUT}        15
${STARTUP_TIMEOUT}        30
${SHORT_WAIT}             3

# Paths
${TEMPLATES_DIR}          ${CURDIR}/../templates
${RESULTS_DIR}            ${CURDIR}/../results
${SCREENSHOT_DIR}         ${CURDIR}/../results/screenshots

# Application
${APP_TITLE}              Enterprise Desktop Application
${APP_EXE}                C:/Program Files/App/app.exe


*** Keywords ***
Take Screenshot On Failure
    Capture On Failure    ${SCREENSHOT_DIR}

Wait And Click
    [Arguments]    ${template}    ${confidence}=${CONFIDENCE_MEDIUM}    ${timeout}=${DEFAULT_TIMEOUT}
    Dynamic Wait For Element    ${template}    timeout=${timeout}    confidence=${confidence}
    Resolution Aware Click    ${template}    confidence=${confidence}

Element Should Be Visible
    [Arguments]    ${template}    ${confidence}=${CONFIDENCE_MEDIUM}
    ${visible}=    Threshold Match    ${template}    threshold=${confidence}
    Should Be True    ${visible}    Element not visible: ${template}

Element Should Not Be Visible
    [Arguments]    ${template}    ${confidence}=${CONFIDENCE_MEDIUM}
    ${visible}=    Threshold Match    ${template}    threshold=${confidence}
    Should Not Be True    ${visible}    Element unexpectedly visible: ${template}
