from PIL import Image
import cv2
import numpy as np
import pytesseract


# Preprocessing function
def preprocess_image(image_path):
    img = cv2.imread(image_path)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
    
    # Increase contrast
    gray = cv2.equalizeHist(gray)
    
    # Apply a bilateral filter to preserve edges
    filtered = cv2.bilateralFilter(gray, 11, 17, 17)
    
    # Apply simple binary thresholding
    _, binary_thresh = cv2.threshold(filtered, 150, 255, cv2.THRESH_BINARY_INV)
    
    # Apply morphological transformations to reduce noise
    kernel = np.ones((1, 1), np.uint8)
    morph = cv2.morphologyEx(binary_thresh, cv2.MORPH_CLOSE, kernel)
    
    # Additional denoising
    denoised = cv2.fastNlMeansDenoising(morph, h=30)
    return denoised

# OCR extraction function
def extract_text(image_path, psm, oem):
    #processed_image = preprocess_image(image_path)
    config = f"--psm {psm} --oem {oem}"
    text = pytesseract.image_to_string(image_path, config=config)
    return text

# Test the images with different PSM and OEM settings
def new_image(image_path_1):
    text_1 = extract_text(image_path_1, psm=4, oem=3)
    print("Extracted Text from Image :")
    print(text_1)
    return text_1


