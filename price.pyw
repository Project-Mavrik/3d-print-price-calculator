"""Opens the print price calculator (calculator.html, in this folder) in its own window.

To change your costs, press "My costs" in the calculator.
"""
import os
import subprocess
import webbrowser
from pathlib import Path

PAGE = Path(__file__).resolve().with_name("calculator.html")
BROWSERS = (r"Microsoft\Edge\Application\msedge.exe", r"Google\Chrome\Application\chrome.exe")


def find_browser():
    for browser in BROWSERS:
        for root in ("ProgramFiles(x86)", "ProgramFiles", "LOCALAPPDATA"):
            path = Path(os.environ.get(root, ""), browser)
            if path.is_file():
                return path
    return None


def main():
    if not PAGE.is_file():
        from tkinter import messagebox
        messagebox.showerror("3D print price calculator", f"calculator.html is missing. It should be here:\n{PAGE}")
        return
    browser = find_browser()
    if browser:
        subprocess.Popen([str(browser), f"--app={PAGE.as_uri()}", "--window-size=400,640"])
    else:
        webbrowser.open(PAGE.as_uri())


if __name__ == "__main__":
    main()
