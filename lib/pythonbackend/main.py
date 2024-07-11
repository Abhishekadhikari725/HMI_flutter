
import pytesseract
import PIL.Image
import re

def serial_no(image):
    # Configure Tesseract with whitelist
    myconfig = r"--psm 4 --oem 3"

    # Extract text from the image
    text = pytesseract.image_to_string(PIL.Image.open(image), config=myconfig)
    print("Start from here:")
    print(text)

    # Define the serial number patterns to look for
    serial_patterns = [
        r"Serial No\. \d{8} -V\d{9}",
        r"Setial No\. \d{8} -V\d{8}",
        r"Serial No \d{8} -V\d{8}",
        r"Setial No \d{8} - V\d{8}"
    ]
    
    present = False
    matched_serial_no = None

    # Check if any of the serial number patterns are present in the text
    for pattern in serial_patterns:
        match = re.search(pattern, text)
        if match:
            present = True
            matched_serial_no = match.group()
            break
    
    if present:
        print(f"Serial number found in the image {image}: {matched_serial_no}")
    else:
        print(f"No serial number found in the image {image}")
    print(present)
    return present, text