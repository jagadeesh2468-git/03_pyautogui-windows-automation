import pyautogui
import time
import os
from datetime import datetime
from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn


class PyAutoGUIKeywords:

    ROBOT_LIBRARY_SCOPE = 'GLOBAL'

    def __init__(self, confidence_default=0.85, timeout_default=10):
        self.confidence_default = float(confidence_default)
        self.timeout_default = float(timeout_default)
        self.screen_width, self.screen_height = pyautogui.size()
        pyautogui.FAILSAFE = True
        pyautogui.PAUSE = 0.3

    @keyword("Resolution Aware Click")
    def resolution_aware_click(self, template, confidence=None):
        confidence = float(confidence) if confidence else self.confidence_default
        location = pyautogui.locateCenterOnScreen(template, confidence=confidence)
        if location is None:
            self.capture_on_failure()
            raise AssertionError(f"Template not found on screen: {template}")
        pyautogui.click(location)
        return location

    @keyword("Dynamic Wait For Element")
    def dynamic_wait_for_element(self, template, timeout=None, confidence=None):
        timeout = float(timeout) if timeout else self.timeout_default
        confidence = float(confidence) if confidence else self.confidence_default
        end_time = time.time() + timeout
        while time.time() < end_time:
            location = pyautogui.locateOnScreen(template, confidence=confidence)
            if location:
                return location
            time.sleep(0.5)
        self.capture_on_failure()
        raise AssertionError(f"Element not found within {timeout}s: {template}")

    @keyword("Threshold Match")
    def threshold_match(self, template, threshold=None):
        threshold = float(threshold) if threshold else self.confidence_default
        location = pyautogui.locateOnScreen(template, confidence=threshold)
        return location is not None

    @keyword("Safe Type")
    def safe_type(self, text, interval=0.05):
        pyautogui.typewrite(str(text), interval=float(interval))

    @keyword("Capture On Failure")
    def capture_on_failure(self, output_dir="results/screenshots"):
        os.makedirs(output_dir, exist_ok=True)
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        path = os.path.join(output_dir, f"failure_{timestamp}.png")
        pyautogui.screenshot(path)
        BuiltIn().log(f"Screenshot saved: {path}", level='WARN')
        return path

    @keyword("Click If Visible")
    def click_if_visible(self, template, confidence=None):
        confidence = float(confidence) if confidence else self.confidence_default
        location = pyautogui.locateOnScreen(template, confidence=confidence)
        if location:
            pyautogui.click(pyautogui.center(location))
            return True
        return False

    @keyword("Get Screen Resolution")
    def get_screen_resolution(self):
        return self.screen_width, self.screen_height

    @keyword("Scroll To Element")
    def scroll_to_element(self, template, confidence=None, scroll_limit=10):
        confidence = float(confidence) if confidence else self.confidence_default
        for _ in range(int(scroll_limit)):
            location = pyautogui.locateOnScreen(template, confidence=confidence)
            if location:
                return location
            pyautogui.scroll(-300)
            time.sleep(0.4)
        raise AssertionError(f"Element not found after scrolling: {template}")
