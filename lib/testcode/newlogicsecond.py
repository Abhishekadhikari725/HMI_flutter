from PIL import Image
import cv2
import numpy as np
import pytesseract

# Paths to the images
image_path = "/home/abhicodenow/Documents/Coding/first/lib/pythonbackend/uploads/CAP5186355957526207679.jpg_cropped.jpg"
processed_image_path = "processed.jpg"

# Preprocessing function
def preprocess_image(image_path):
    img = cv2.imread(image_path)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    
    # Increase contrast
    gray = cv2.equalizeHist(gray)
    
    # Apply simple binary thresholding
    _, binary_thresh = cv2.threshold(gray, 150, 255, cv2.THRESH_BINARY_INV)
    
    # Apply morphological transformations to reduce noise
    kernel = np.ones((1, 1), np.uint8)
    morph = cv2.morphologyEx(binary_thresh, cv2.MORPH_CLOSE, kernel)
    
    # Additional denoising
    denoised = cv2.fastNlMeansDenoising(morph, h=30)
    
    return denoised

# Process the image
processed_image = preprocess_image(image_path)

# Save the processed image for inspection
cv2.imwrite(processed_image_path, processed_image)

# OCR extraction
config = "--psm 3"  # Page segmentation mode
text = pytesseract.image_to_string(processed_image, config=config)

# Extract serial number
serial_number = None
lines = text.split("\n")
for line in lines:
    if "Serial No" in line or "SerialNo" in line or "SerialNo." in line:
        serial_number = line.strip()
        break

(serial_number, text, processed_image_path)
print(text)
